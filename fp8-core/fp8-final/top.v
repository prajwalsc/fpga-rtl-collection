// Clock Divider Module
module clock_divider (
    input clk_in,          // Input clock (fast clock source)
    input reset,           // Reset signal
    output reg clk_fast,   // Fast clock for multiplier and adder (6x slower clock)
    output reg clk_slow    // Slow clock for dot product (1x)
);
    reg [2:0] counter;

    always @(posedge clk_in or posedge reset) begin
        if (reset) begin
            counter <= 3'd0;
            clk_fast <= 1'b0;
            clk_slow <= 1'b0;
        end else begin
            counter <= counter + 1;
            clk_fast <= ~clk_fast; // Toggle every cycle (2x input clk frequency)
            if (counter == 3'd5) begin
                clk_slow <= ~clk_slow; // Toggle every 6 cycles
                counter <= 3'd0;
            end
        end
    end
endmodule

// FP8 Multiplier Module
module fp8_multiplier (
    input clk,                  // Fast clock signal
    input reset,                // Reset signal
    input [7:0] a,              // FP8 input A (1 sign, 3 exp, 4 mantissa)
    input [7:0] b,              // FP8 input B
    output reg [7:0] result     // FP8 result
);
    // Pipeline registers
    reg [7:0] stage1_a, stage1_b;
    reg [15:0] stage2_mant_mult;
    reg [4:0] stage2_exp_sum;
    reg stage2_sign;
    reg [7:0] stage3_result;

    // Stage 1: Extract fields and register inputs
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage1_a <= 8'b0;
            stage1_b <= 8'b0;
        end else begin
            stage1_a <= a;
            stage1_b <= b;
        end
    end

    wire sign_a = stage1_a[7];
    wire sign_b = stage1_b[7];
    wire [2:0] exp_a = stage1_a[6:4];
    wire [2:0] exp_b = stage1_b[6:4];
    wire [4:0] mant_a = {1'b1, stage1_a[3:0]}; // Implicit leading 1
    wire [4:0] mant_b = {1'b1, stage1_b[3:0]};

    // Stage 2: Multiply mantissas, add exponents
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage2_mant_mult <= 16'b0;
            stage2_exp_sum <= 5'b0;
            stage2_sign <= 1'b0;
        end else begin
            stage2_mant_mult <= mant_a * mant_b;
            stage2_exp_sum <= exp_a + exp_b - 3'b011; // Bias = 3
            stage2_sign <= sign_a ^ sign_b;
        end
    end

    // Stage 3: Normalize and round
    wire [3:0] shift_amount = stage2_mant_mult[9] ? 0 :
                              stage2_mant_mult[8] ? 1 :
                              stage2_mant_mult[7] ? 2 : 3;
    wire [9:0] shifted_mant = stage2_mant_mult[9:0] >> shift_amount;
    wire [4:0] normalized_exp = stage2_exp_sum + shift_amount;
    wire [3:0] mant_out = shifted_mant[7:4]; // Truncate for simplicity

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage3_result <= 8'b0;
        end else begin
            if (normalized_exp > 5'b111) begin
                stage3_result <= {stage2_sign, 3'b111, 4'b0000}; // Infinity
            end else if (normalized_exp < 5'b000) begin
                stage3_result <= {stage2_sign, 7'b0000000}; // Zero
            end else begin
                stage3_result <= {stage2_sign, normalized_exp[2:0], mant_out};
            end
        end
    end

    always @(posedge clk or posedge reset) begin
        if (reset) result <= 8'b0;
        else result <= stage3_result;
    end
endmodule

// FP8 Adder Module
module fp8_adder (
    input clk,                  // Fast clock signal
    input reset,                // Reset signal
    input [7:0] a,              // FP8 input A
    input [7:0] b,              // FP8 input B
    output reg [7:0] result     // FP8 result
);
    // Pipeline registers
    reg [7:0] stage1_a, stage1_b;
    reg [5:0] stage2_mant_a, stage2_mant_b; // Extra bit for overflow
    reg stage2_sign_a, stage2_sign_b;
    reg [2:0] stage2_exp;
    reg [6:0] stage3_mant_sum; // Extra bit for normalization
    reg [2:0] stage3_exp_out;
    reg stage3_sign_out;

    // Stage 1: Align exponents
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage1_a <= 8'b0;
            stage1_b <= 8'b0;
        end else begin
            stage1_a <= a;
            stage1_b <= b;
        end
    end

    wire sign_a = stage1_a[7];
    wire sign_b = stage1_b[7];
    wire [2:0] exp_a = stage1_a[6:4];
    wire [2:0] exp_b = stage1_b[6:4];
    wire [4:0] mant_a = {1'b1, stage1_a[3:0]};
    wire [4:0] mant_b = {1'b1, stage1_b[3:0]};

    wire [2:0] exp_diff = (exp_a > exp_b) ? (exp_a - exp_b) : (exp_b - exp_a);
    wire [5:0] aligned_mant_a = (exp_a > exp_b) ? {mant_a, 1'b0} : ({mant_a, 1'b0} >> exp_diff);
    wire [5:0] aligned_mant_b = (exp_b > exp_a) ? {mant_b, 1'b0} : ({mant_b, 1'b0} >> exp_diff);
    wire [2:0] common_exp = (exp_a > exp_b) ? exp_a : exp_b;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage2_mant_a <= 6'b0;
            stage2_mant_b <= 6'b0;
            stage2_sign_a <= 1'b0;
            stage2_sign_b <= 1'b0;
            stage2_exp <= 3'b0;
        end else begin
            stage2_mant_a <= aligned_mant_a;
            stage2_mant_b <= aligned_mant_b;
            stage2_sign_a <= sign_a;
            stage2_sign_b <= sign_b;
            stage2_exp <= common_exp;
        end
    end

    // Stage 2: Add/subtract mantissas
    wire [6:0] mant_sum = (stage2_sign_a == stage2_sign_b) ?
                          (stage2_mant_a + stage2_mant_b) :
                          (stage2_mant_a >= stage2_mant_b) ?
                          (stage2_mant_a - stage2_mant_b) :
                          (stage2_mant_b - stage2_mant_a);
    wire result_sign = (stage2_sign_a == stage2_sign_b) ? stage2_sign_a :
                       (stage2_mant_a >= stage2_mant_b) ? stage2_sign_a : stage2_sign_b;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            stage3_mant_sum <= 7'b0;
            stage3_exp_out <= 3'b0;
            stage3_sign_out <= 1'b0;
        end else begin
            stage3_mant_sum <= mant_sum;
            stage3_exp_out <= stage2_exp;
            stage3_sign_out <= result_sign;
        end
    end

    // Stage 3: Normalize and round
    wire [2:0] shift_amount = stage3_mant_sum[6] ? 0 :
                              stage3_mant_sum[5] ? 1 :
                              stage3_mant_sum[4] ? 2 : 3;
    wire [6:0] shifted_mant = stage3_mant_sum >> shift_amount;
    wire [3:0] mant_out = shifted_mant[4:1]; // Truncate (could add rounding)
    wire [2:0] final_exp = stage3_exp_out + shift_amount;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            result <= 8'b0;
        end else begin
            if (final_exp > 3'b111) begin
                result <= {stage3_sign_out, 3'b111, 4'b0000}; // Infinity
            end else if (final_exp < 3'b000 && shifted_mant == 0) begin
                result <= {stage3_sign_out, 7'b0000000}; // Zero
            end else begin
                result <= {stage3_sign_out, final_exp, mant_out};
            end
        end
    end
endmodule

// FP8 Dot Product Module
module fp8_dot_product_25 (
    input clk_slow,            // Slow clock for dot product
    input clk_fast,            // Fast clock for multiplier and adder
    input reset,               // Reset signal
    input [95:0] A_vec_flat_25,// 12 FP8 numbers
    input [95:0] B_vec_flat_25,// 12 FP8 numbers
    output reg [7:0] dp_result_25 // Final FP8 dot product result
);
    // Internal wires to hold unpacked FP8 numbers
    wire [7:0] A_VEC_25 [0:11];
    wire [7:0] B_VEC_25 [0:11];

    // Unpack the flattened vectors into individual FP8 numbers
    genvar i;
    generate
        for (i = 0; i < 12; i = i + 1) begin: unpack_A
            assign A_VEC_25[i] = A_vec_flat_25[i*8 + 7 -: 8];
        end
    endgenerate

    generate
        for (i = 0; i < 12; i = i + 1) begin: unpack_B
            assign B_VEC_25[i] = B_vec_flat_25[i*8 + 7 -: 8];
        end
    endgenerate

    // Dot product control signals
    reg [3:0] index_25; // Index to step through 12 elements
    reg [7:0] acc_25;   // Accumulator for dot product result (FP8 format)

    // Wires for intermediate results from the multiplier and adder
    wire [7:0] mult_out_25;
    wire [7:0] adder_out_25;

    // Instantiate the pipelined FP8 multiplier
    fp8_multiplier mult_inst_25 (
        .clk(clk_fast),
        .reset(reset),
        .a(A_VEC_25[index_25]),
        .b(B_VEC_25[index_25]),
        .result(mult_out_25)
    );

    // Instantiate the pipelined FP8 adder
    fp8_adder adder_inst_25 (
        .clk(clk_fast),
        .reset(reset),
        .a(acc_25),
        .b(mult_out_25),
        .result(adder_out_25)
    );

    // Dot product state machine (runs on slow clock)
    always @(posedge clk_slow or posedge reset) begin
        if (reset) begin
            index_25 <= 4'd0;
            acc_25 <= 8'b0;
            dp_result_25 <= 8'b0;
        end else begin
            if (index_25 < 4'd12) begin
                acc_25 <= adder_out_25; // Adder output is ready after 6 fast cycles
                index_25 <= index_25 + 1;
            end else begin
                dp_result_25 <= acc_25;
            end
        end
    end
endmodule

// Top-Level Module (for integration)
module top (
    input clk_in,              // Input clock
    input reset,               // Reset signal
    input [95:0] A_vec_flat_25,
    input [95:0] B_vec_flat_25,
    output [7:0] dp_result_25
);
    wire clk_fast, clk_slow;

    clock_divider clk_div (
        .clk_in(clk_in),
        .reset(reset),
        .clk_fast(clk_fast),
        .clk_slow(clk_slow)
    );

    fp8_dot_product_25 dp_inst (
        .clk_slow(clk_slow),
        .clk_fast(clk_fast),
        .reset(reset),
        .A_vec_flat_25(A_vec_flat_25),
        .B_vec_flat_25(B_vec_flat_25),
        .dp_result_25(dp_result_25)
    );
endmodule

`timescale 1ns/1ns

module tb_top;

    // Testbench signals
    reg clk_in;
    reg reset;
    reg [95:0] A_vec_flat_25;
    reg [95:0] B_vec_flat_25;
    wire [7:0] dp_result_25;
    
    reg [7:0] A_VECTORS [0:11];
    reg [7:0] B_VECTORS [0:11];

    // Instantiate the top module
    top dut (
        .clk_in(clk_in),
        .reset(reset),
        .A_vec_flat_25(A_vec_flat_25),
        .B_vec_flat_25(B_vec_flat_25),
        .dp_result_25(dp_result_25)
    );

    // Clock generation (3 MHz, 333 ns period)
    initial begin
        clk_in = 0;
        forever #166.5 clk_in = ~clk_in; // 333 ns period (3 MHz)
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        A_vec_flat_25 = 96'b0;
        B_vec_flat_25 = 96'b0;

        // Apply reset for 1 µs (3 cycles of clk_in)
        #1000 reset = 0;

        // Assign the provided FP8 values
        A_VECTORS[0]  = 8'b00101000; // 0.09375
        A_VECTORS[1]  = 8'b00110000; // 0.1875
        A_VECTORS[2]  = 8'b00110100; // 0.25
        A_VECTORS[3]  = 8'b10111000; // -0.28125
        A_VECTORS[4]  = 8'b01000000; // 0.375
        A_VECTORS[5]  = 8'b01000100; // 0.5
        A_VECTORS[6]  = 8'b01000110; // 0.5625
        A_VECTORS[7]  = 8'b01001000; // 0.625
        A_VECTORS[8]  = 8'b11001010; // -0.75
        A_VECTORS[9]  = 8'b01010000; // 0.75
        A_VECTORS[10] = 8'b01010010; // 0.875
        A_VECTORS[11] = 8'b01010011; // 0.9375

        B_VECTORS[0]  = 8'b00110100; // 0.25
        B_VECTORS[1]  = 8'b11010011; // -0.9375
        B_VECTORS[2]  = 8'b00101100; // 0.125
        B_VECTORS[3]  = 8'b01010000; // 0.75
        B_VECTORS[4]  = 8'b01010010; // 0.875
        B_VECTORS[5]  = 8'b11001010; // -0.75
        B_VECTORS[6]  = 8'b00111000; // 0.28125
        B_VECTORS[7]  = 8'b01001000; // 0.625
        B_VECTORS[8]  = 8'b00101000; // 0.09375
        B_VECTORS[9]  = 8'b00110000; // 0.1875
        B_VECTORS[10] = 8'b11000000; // -0.375
        B_VECTORS[11] = 8'b01000110; // 0.5625

        // Pack the vectors into 96-bit inputs
        A_vec_flat_25 = {A_VECTORS[11], A_VECTORS[10], A_VECTORS[9], A_VECTORS[8],
                         A_VECTORS[7], A_VECTORS[6], A_VECTORS[5], A_VECTORS[4],
                         A_VECTORS[3], A_VECTORS[2], A_VECTORS[1], A_VECTORS[0]};
        B_vec_flat_25 = {B_VECTORS[11], B_VECTORS[10], B_VECTORS[9], B_VECTORS[8],
                         B_VECTORS[7], B_VECTORS[6], B_VECTORS[5], B_VECTORS[4],
                         B_VECTORS[3], B_VECTORS[2], B_VECTORS[1], B_VECTORS[0]};

        // Wait for the dot product to complete (12 cycles of clk_slow, each 2 µs)
        #24000; // 24 µs (12 * 2 µs + reset time)

        // Display the result
        $display("Dot Product Result: %b (FP8)", dp_result_25);

        // End simulation
        #1000 $finish;
    end

    // Monitor for debugging (optional)
    initial begin
        $monitor("Time=%t reset=%b clk_slow=%b clk_fast=%b A_vec[0]=%b B_vec[0]=%b dp_result=%b",
                 $time, reset, dut.clk_slow, dut.clk_fast, A_vec_flat_25[7:0], B_vec_flat_25[7:0], dp_result_25);
    end

endmodule