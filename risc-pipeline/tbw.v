// Test bench for the MIPS pipeline - Forward Chaining + 2-Bit Branch Predictor Scenario
module proc_tb_forward_chaining_2bit();
    reg clk_68, rst_68;
    wire [31:0] mrd_d_68, mrd_i_68;
    wire [31:0] mwd_d_68, mwd_i_68;
    wire [31:0] mwa_d_68, mwa_i_68;
    wire [31:0] mra_d_68, mra_i_68;
    wire mwr_d_68, mwr_i_68;

    reg [31:0] iteration_count_68;
    reg [31:0] dot_product_result_68;

    proc DUT(clk_68, rst_68, mrd_i_68, mwd_i_68, mra_i_68, mwa_i_68, mwr_i_68, mrd_d_68, mwd_d_68, mra_d_68, mwa_d_68, mwr_d_68);
    ins_mem_51 m0(.clk_51(clk_68), .waddr_51(mwa_i_68), .wdata_51(mwd_i_68), .write_51(mwr_i_68), .raddr_51(mra_i_68), .rdata_51(mrd_i_68));
    data_mem_51 m1(.clk_51(clk_68), .waddr_51(mwa_d_68), .wdata_51(mwd_d_68), .write_51(mwr_d_68), .raddr_51(mra_d_68), .rdata_51(mrd_d_68));

    initial begin
        clk_68 = 1'b0;
        forever #5 clk_68 = ~clk_68;
    end

    initial begin
        rst_68 = 1'b0;
        #2 rst_68 = 1'b1;
        #5 rst_68 = 1'b0;
    end

    initial begin
        iteration_count_68 = 32'h0;
        dot_product_result_68 = 32'h0;

        #12;

        force mra_i_68 = 32'h0;
        force mrd_i_68 = 32'h00000825;
        force mra_d_68 = 32'h0;
        force mrd_d_68 = 32'h0;
        force mwd_d_68 = 32'h0;
        force mwa_d_68 = 32'h0;
        force mwr_d_68 = 1'b0;

        #10;
        force mra_i_68 = 32'h4;
        force mrd_i_68 = 32'h10E00007;

        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;

        // Iteration 0
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd100;
        force mrd_d_68 = 32'd0;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd200;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (0 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10; // No stall (correct prediction)

        // Iteration 1
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd104;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd204;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (1 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10;

        // Iteration 2
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd108;
        force mrd_d_68 = 32'd7;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd208;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (7 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10;

        // Iteration 3
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd112;
        force mrd_d_68 = 32'd9;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd212;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (9 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10;

        // Iteration 4
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd116;
        force mrd_d_68 = 32'd0;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd216;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (0 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10;

        // Iteration 5
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd120;
        force mrd_d_68 = 32'd0;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd220;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (0 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10;

        // Iteration 6
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd124;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd224;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (1 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10;

        // Iteration 7
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd128;
        force mrd_d_68 = 32'd6;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd228;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (6 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #10;

        // Iteration 8
        #10;
        force mra_i_68 = 32'h8;
        force mrd_i_68 = 32'h8C620000;
        force mra_d_68 = 32'd132;
        force mrd_d_68 = 32'd8;
        #10;
        force mra_i_68 = 32'hC;
        force mrd_i_68 = 32'h8CA40000;
        force mra_d_68 = 32'd232;
        force mrd_d_68 = 32'd1;
        #10;
        force mra_i_68 = 32'h10;
        force mrd_i_68 = 32'h00441018;
        dot_product_result_68 = dot_product_result_68 + (8 * 1);
        #10;
        force mra_i_68 = 32'h14;
        force mrd_i_68 = 32'h00220825;
        #10;
        force mra_i_68 = 32'h18;
        force mrd_i_68 = 32'h24630004;
        #10;
        force mra_i_68 = 32'h1C;
        force mrd_i_68 = 32'h24A50004;
        #10;
        force mra_i_68 = 32'h20;
        force mrd_i_68 = 32'h24E70001;
        iteration_count_68 = iteration_count_68 + 1;
        #10;
        force mra_i_68 = 32'h24;
        force mrd_i_68 = 32'h08000002;
        #20; // Stall for 2 cycles due to branch misprediction (branch not taken)

        // End of loop: jr $r31
        #10;
        force mra_i_68 = 32'h28;
        force mrd_i_68 = 32'h03E00008;
        force mra_d_68 = 32'h0;
        force mrd_d_68 = 32'h0;

        #20;
        $display("Final Dot Product Result: %0d", dot_product_result_68);
        if (dot_product_result_68 == 32) begin
            $display("Test Passed: Dot Product = 32");
        end else begin
            $display("Test Failed: Expected 32, Got %0d", dot_product_result_68);
       
        release mra_i_68;
        release mrd_i_68;
        release mra_d_68;
        release mrd_d_68;
        release mwd_d_68;
        release mwa_d_68;
        release mwr_d_68;

        $finish();
    end

end

endmodule