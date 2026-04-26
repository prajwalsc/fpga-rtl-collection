module tb_cache_sim;

    reg clk68, rst68, valid68;
    reg [31:0] addr68;
    wire hit68;
    wire [31:0] total_accesses68, total_hits68;

    // Sim config parameters (override using generics if needed)
    parameter CACHE_SIZE68 =  8192;
    parameter BLOCK_SIZE68 = 32;
    parameter ASSOCIATIVITY68 = 4;

    cache_sim #(
        .CACHE_SIZE68(CACHE_SIZE68),
        .BLOCK_SIZE68(BLOCK_SIZE68),
        .ASSOCIATIVITY68(ASSOCIATIVITY68)
    ) dut (
        .clk68(clk68),
        .rst68(rst68),
        .valid68(valid68),
        .addr68(addr68),
        .hit68(hit68),
        .total_accesses68(total_accesses68),
        .total_hits68(total_hits68)
    );

    always #5 clk68 = ~clk68;

    integer fd68, code68;
    integer offset68, last_addr68;
    integer restored_addr68;

    initial begin
        clk68 = 0;
        rst68 = 1;
        valid68 = 0;
        addr68 = 0;
        last_addr68 = 0;

        #10 rst68 = 0;

        fd68 = $fopen("addr_trace.txt", "r");
        if (fd68 == 0) begin
            $display("ERROR: Cannot open addr_trace.txt");
            $finish;
        end

        while (!$feof(fd68)) begin
            code68 = $fscanf(fd68, "%d\n", offset);
            restored_addr68 = last_addr68 + offset68;
            last_addr68 = restored_addr68;

            @(posedge clk68);
            valid68 = 1;
            addr68 = restored_addr68;
            @(posedge clk68);
            valid68 = 0;
            #10;
        end

        $fclose(fd);

        $display("=========================================");
        $display("CONFIGURATION:");
        $display("  CACHE SIZE     = %0d bytes", CACHE_SIZE68);
        $display("  BLOCK SIZE     = %0d bytes", BLOCK_SIZE68);
        $display("  ASSOCIATIVITY  = %0d ways", ASSOCIATIVITY68);
        $display("RESULTS:");
        $display("  TOTAL ACCESSES = %0d", total_accesses68);
        $display("  TOTAL HITS     = %0d", total_hits68);
        $display("  HIT RATIO      = %f", total_hits68 * 1.0 / total_accesses68);
        $display("  MISS RATE      = %f", 1.0 - (total_hits68 * 1.0 / total_accesses68));
        $display("=========================================");

        $finish;
    end
endmodule

