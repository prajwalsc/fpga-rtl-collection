module fp8_multiplier (
    input clk,                  // Clock signal
    input reset,                // Reset signal
    input [7:0] a,              // FP8 input A (1 sign bit, 3 exponent bits, 4 mantissa bits)
    input [7:0] b,              // FP8 input B
    output reg [7:0] result     // FP8 result
);

    // Pipeline registers
    reg [7:0] stage1_a, stage1_b;
    reg [15:0] stage2_mant_mult;
    reg [4:0] stage2_exp_sum;
    reg stage2_sign;
    reg [7:0] stage3_result;

    // Stage 1: Extract fields and multiply mantissas
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage1_a <= 8'b0;
            stage1_b <= 8'b0;
        end else begin
            // Pass inputs to pipeline registers
            stage1_a <= a;
            stage1_b <= b;
        end
    end

    wire sign_a = stage1_a[7];
    wire sign_b = stage1_b[7];
    wire [2:0] exp_a = stage1_a[6:4];
    wire [2:0] exp_b = stage1_b[6:4];
    wire [4:0] mant_a = {1'b1, stage1_a[3:0]}; // Implicit leading 1 for normalized numbers
    wire [4:0] mant_b = {1'b1, stage1_b[3:0]}; 

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage2_mant_mult <= 16'b0;
            stage2_exp_sum <= 5'b0;
            stage2_sign <= 1'b0;
        end else begin
            // Multiply mantissas and add exponents (adjust for bias)
            stage2_mant_mult <= mant_a * mant_b; 
            stage2_exp_sum <= exp_a + exp_b - 3'b011; // Bias adjustment for FP8 format
            stage2_sign <= sign_a ^ sign_b;          // XOR for resulting sign
        end
    end

    // Stage 2: Normalize the result
    wire normalized = stage2_mant_mult[9];         // Check if MSB is set after multiplication
    wire [3:0] normalized_mantissa = normalized ? 
                                      stage2_mant_mult[9:6] : 
                                      stage2_mant_mult[8:5]; // Shift right if not normalized
    wire [4:0] normalized_exponent = normalized ? 
                                      (stage2_exp_sum + 1) : 
                                      stage2_exp_sum;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage3_result <= 8'b0;
        end else begin
            // Prepare rounded result for next pipeline stage
            if (normalized_exponent > 5'b111) begin 
                // Handle overflow case (set to infinity)
                stage3_result <= {stage2_sign, 3'b111, 4'b0000};
            end else if (normalized_exponent < 5'b000) begin 
                // Handle underflow case (set to zero)
                stage3_result <= {stage2_sign, 7'b0000000};
            end else begin 
                // Normal rounding logic (truncate mantissa)
                stage3_result <= {stage2_sign, normalized_exponent[2:0], normalized_mantissa};
            end
        end
    end

    // Stage 3: Output the result
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            result <= 8'b0;
        end else begin
            result <= stage3_result; // Final result after rounding and normalization
        end
    end

endmodule

module fp8_adder (
    input clk,                  // Clock signal
    input reset,                // Reset signal
    input [7:0] a,              // FP8 input A (1 sign bit, 3 exponent bits, 4 mantissa bits)
    input [7:0] b,              // FP8 input B
    output reg [7:0] result     // FP8 result
);

    // Pipeline registers
    reg [7:0] stage1_a, stage1_b;
    reg [4:0] stage2_mant_a, stage2_mant_b;
    reg stage2_sign_a, stage2_sign_b;
    reg [2:0] stage2_exp_a, stage2_exp_b;
    reg [5:0] stage3_mant_sum;
    reg [2:0] stage3_exp_out;
    reg stage3_sign_out;

    // Stage 1: Align Exponents
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage1_a <= 8'b0;
            stage1_b <= 8'b0;
        end else begin
            // Pass inputs to pipeline registers
            stage1_a <= a;
            stage1_b <= b;
        end
    end

    wire sign_a = stage1_a[7];
    wire sign_b = stage1_b[7];
    wire [2:0] exp_a = stage1_a[6:4];
    wire [2:0] exp_b = stage1_b[6:4];
    wire [4:0] mant_a = {1'b1, stage1_a[3:0]}; // Implicit leading 1 for normalized numbers
    wire [4:0] mant_b = {1'b1, stage1_b[3:0]};

    wire [2:0] exp_diff = (exp_a > exp_b) ? (exp_a - exp_b) : (exp_b - exp_a);
    wire [4:0] aligned_mant_a = (exp_a > exp_b) ? mant_a : (mant_a >> exp_diff);
    wire [4:0] aligned_mant_b = (exp_b > exp_a) ? mant_b : (mant_b >> exp_diff);
    wire [2:0] common_exp = (exp_a > exp_b) ? exp_a : exp_b;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage2_mant_a <= 5'b0;
            stage2_mant_b <= 5'b0;
            stage2_sign_a <= 1'b0;
            stage2_sign_b <= 1'b0;
            stage2_exp_a <= 3'b0;
            stage2_exp_b <= 3'b0;
        end else begin
            // Pass aligned mantissas and signs to the next pipeline stage
            stage2_mant_a <= aligned_mant_a;
            stage2_mant_b <= aligned_mant_b;
            stage2_sign_a <= sign_a;
            stage2_sign_b <= sign_b;
            stage2_exp_a <= common_exp; // Common exponent for both inputs
        end
    end

    // Stage 2: Add/Subtract Mantissas
    wire [5:0] mant_sum = (stage2_sign_a == stage2_sign_b) ?
                          (stage2_mant_a + stage2_mant_b) : 
                          ((stage2_mant_a >= stage2_mant_b) ?
                           (stage2_mant_a - stage2_mant_b) :
                           (stage2_mant_b - stage2_mant_a));
                           
    wire result_sign = (stage2_sign_a == stage2_sign_b) ? 
                       stage2_sign_a : 
                       ((stage2_mant_a >= stage2_mant_b) ? 
                        stage2_sign_a : 
                        stage2_sign_b);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage3_mant_sum <= 6'b0;
            stage3_exp_out <= 3'b0;
            stage3_sign_out <= 1'b0;
        end else begin
            // Pass intermediate results to the next pipeline stage
            stage3_mant_sum <= mant_sum;
            stage3_exp_out <= common_exp; // Exponent remains unchanged for now
            stage3_sign_out <= result_sign;
        end
    end

    // Stage 3: Normalize and Round Result
    wire normalized = (stage3_mant_sum[5]);         // Check if MSB is set after addition/subtraction
    wire [4:0] normalized_mantissa = normalized ? 
                                      (stage3_mant_sum[5:1]) : 
                                      (stage3_mant_sum[4:0]); 
                                      
    wire [2:0] final_exponent = normalized ? 
                                (stage3_exp_out + 1) : 
                                (stage3_exp_out);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            result <= 8'b0;
        end else begin
            if (final_exponent > 3'b111) begin 
                // Handle overflow case (set to infinity)
                result <= {stage3_sign_out, 3'b111, 4'b0000};
            end else if (final_exponent < 3'b000) begin 
                // Handle underflow case (set to zero)
                result <= {stage3_sign_out, 7'b0000000};
            end else begin 
                // Combine fields into the final FP8 result
                result <= {stage3_sign_out, final_exponent, normalized_mantissa[3:0]};
            end
        end
    end

endmodule

module fp8_dot_product (
    input clk,                  // Clock signal
    input reset,                // Reset signal
    input [7:0] A [11:0],       // 12-element FP8 input vector A
    input [7:0] B [11:0],       // 12-element FP8 input vector B
    output reg [7:0] result     // Final FP8 dot product result
);

    // Internal signals
    reg [3:0] index;            // Index for iterating through vectors
    reg [7:0] partial_sum;      // Accumulated partial sum
    wire [7:0] product;         // Output of FP8 multiplier
    wire [7:0] sum;             // Output of FP8 adder

    // Instantiate the FP8 multiplier
    fp8_multiplier mult89 (
        .clk(clk),
        .reset(reset),
        .a(A[index]),
        .b(B[index]),
        .result(product)
    );

    // Instantiate the FP8 adder
    fp8_adder add89 (
        .clk(clk),
        .reset(reset),
        .a(partial_sum),
        .b(product),
        .result(sum)
    );

    // State machine for dot product computation
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            index <= 4'b0000;       // Reset index to 0
            partial_sum <= 8'b0;   // Reset partial sum to 0
            result <= 8'b0;        // Reset final result to 0
        end else begin
            if (index < 12) begin
                partial_sum <= sum;   // Accumulate the sum in pipeline stages
                index <= index + 1;   // Move to the next element in vectors A and B
            end else begin
                result <= partial_sum; // Final result after all iterations
            end
        end
    end

endmodule


module fp8_dot_product_25 (
    input         clk_25,       // Clock input
    input         reset_25,     // Asynchronous reset
    output reg [7:0] dp_result_25  // Final FP8 dot product result
);


    reg [7:0] A_VEC_25 [0:11];
    reg [7:0] B_VEC_25 [0:11];


    reg [3:0] index_25;
    reg [7:0] acc_25;

    wire [7:0] mult_out_25;
    wire [7:0] adder_out_25;

    fp8_multiplier_25 mult_inst_25 (
        .clk_25    (clk_25),
        .reset_25  (reset_25),
        .a_25      (A_VEC_25[index_25]),
        .b_25      (B_VEC_25[index_25]),
        .result_25 (mult_out_25)
    );

    fp8_adder_25 adder_inst_25 (
        .clk_25    (clk_25),
        .reset_25  (reset_25),
        .a_25      (acc_25),
        .b_25      (mult_out_25),
        .result_25 (adder_out_25)
    );

    integer i;
    initial begin
        // Initialize A_VEC_25 with FP8 values.
        A_VEC_25[0]  = 8'b00101000; //  0.1       ≈ 0.09375
        A_VEC_25[1]  = 8'b00110000; //  0.2       ≈ 0.1875
        A_VEC_25[2]  = 8'b00110100; //  0.25
        A_VEC_25[3]  = 8'b10111000; // -0.3       ≈ -0.28125
        A_VEC_25[4]  = 8'b01000000; //  0.4       ≈ 0.375
        A_VEC_25[5]  = 8'b01000100; //  0.5
        A_VEC_25[6]  = 8'b01000110; //  0.55      ≈ 0.5625
        A_VEC_25[7]  = 8'b01001000; //  0.6       ≈ 0.625
        A_VEC_25[8]  = 8'b11001010; // -0.75
        A_VEC_25[9]  = 8'b01010000; //  0.8       ≈ 0.75
        A_VEC_25[10] = 8'b01010010; //  0.875
        A_VEC_25[11] = 8'b01010011; //  0.9       ≈ 0.9375

        // Initialize B_VEC_25 with FP8 values.
        B_VEC_25[0]  = 8'b00110100; //  0.25
        B_VEC_25[1]  = 8'b11010011; // -0.9      ≈ -0.9375
        B_VEC_25[2]  = 8'b00101100; //  0.125
        B_VEC_25[3]  = 8'b01010000; //  0.8      ≈ 0.75
        B_VEC_25[4]  = 8'b01010010; //  0.875
        B_VEC_25[5]  = 8'b11001010; // -0.75
        B_VEC_25[6]  = 8'b00111000; //  0.3      ≈ 0.28125
        B_VEC_25[7]  = 8'b01001000; //  0.6      ≈ 0.625
        B_VEC_25[8]  = 8'b00101000; //  0.1      ≈ 0.09375
        B_VEC_25[9]  = 8'b00110000; //  0.2      ≈ 0.1875
        B_VEC_25[10] = 8'b11000000; // -0.4      ≈ -0.375
        B_VEC_25[11] = 8'b01000110; //  0.55     ≈ 0.5625
    end

    always @(posedge clk_25 or posedge reset_25) begin
        if (reset_25) begin
            index_25     <= 4'd0;
            acc_25       <= 8'b0;
            dp_result_25 <= 8'b0;
        end else begin
            if (index_25 < 4'd12) begin
                // Update the accumulator with the adder's output.
                acc_25   <= adder_out_25;
                // Move to the next element.
                index_25 <= index_25 + 1;
            end else begin
                // All 12 elements processed: output the final dot product.
                dp_result_25 <= acc_25;
            end
        end
    end

endmodule
