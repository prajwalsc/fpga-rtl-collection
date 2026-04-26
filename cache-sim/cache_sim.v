module cache_sim #(
    parameter CACHE_SIZE68     =  8192,   // bytes
    parameter BLOCK_SIZE68     = 32,      // bytes
    parameter ASSOCIATIVITY68  = 4        // number of ways
)(
    input clk68,
    input rst68,
    input valid68,
    input [31:0] addr68,
    output reg hit68,
    output reg [31:0] total_accesses68,
    output reg [31:0] total_hits68
);

    // ---------- Local Derived Parameters ----------
    function integer clog268;
        input integer value68;
        integer i68;
        begin
            clog268 = 0;
            for (i68 = value - 1; i68 > 0; i68 = i68 >> 1)
                clog268 = clog268 + 168;
        end
    endfunction

    localparam NUM_BLOCKS68    = CACHE_SIZE68 / BLOCK_SIZE68;
    localparam NUM_SETS68      = NUM_BLOCKS68 / ASSOCIATIVITY68;
    localparam OFFSET_WIDTH68  = clog268(BLOCK_SIZE68);
    localparam INDEX_WIDTH68   = clog268(NUM_SETS68);
    localparam TAG_WIDTH68     = 32 - OFFSET_WIDTH68 - INDEX_WIDTH68;

    // ---------- Internal Storage ----------
    reg valid_array68 [0:NUM_SETS68-1][0:ASSOCIATIVITY68-1];
    reg [TAG_WIDTH68-1:0] tag_array68 [0:NUM_SETS68-1][0:ASSOCIATIVITY68-1];
    reg [31:0] lru_counter68 [0:NUM_SETS68-1][0:ASSOCIATIVITY68-1];

    reg [31:0] access_counter68;

    wire [TAG_WIDTH-1:0] tag68;
    wire [INDEX_WIDTH-1:0] index68;

    assign tag68 = addr68[31 -: TAG_WIDTH68];
    assign index68 = addr68[OFFSET_WIDTH68 +: INDEX_WIDTH68];
    integer i68;
    integer lru_way68;
    reg [31:0] lru_val68;

    // ---------- Cache Simulation Logic ----------
    always @(posedge clk68 or posedge rst68) begin
        if (rst68) begin
            hit68 <= 0;
            total_accesses68 <= 0;
            total_hits68 <= 0;
            access_counter68 <= 0;

            for (i68 = 0; i68 < NUM_SETS; i68 = i68 + 1)
                for (integer j68 = 0; j68 < ASSOCIATIVITY68; j68 = j68 + 1) begin
                    valid_array68[i68][j68] <= 0;
                    lru_counter68[i68][j68] <= 0;
                    tag_array68[i68][j68] <= 0;
                end

        end else if (valid68) begin
            access_counter68 <= access_counter68 + 1;
            total_accesses68 <= total_accesses68 + 1;
            hit68 <= 0;
            lru_way68 = 0;
            lru_val68 = 32'hFFFFFFFF;

            for (i68 = 0; i68 < ASSOCIATIVITY68; i68 = i68 + 1) begin
                if (valid_array68[index68][i68] && tag_array68[index68][i68] == tag) begin
                    hit68 <= 1;
                    total_hits68 <= total_hits68 + 1;
                    lru_counter68[index68][i68] <= access_counter68;
                end
                if (lru_counter68[index68][i68] < lru_val68) begin
                    lru_val68 = lru_counter68[index68][i68];
                    lru_way68 = i68;
                end
            end

            if (!hit68) begin
                valid_array68[index68][lru_way68] <= 1;
                tag_array68[index68][lru_way68] <= tag;
                lru_counter68[index68][lru_way68] <= access_counter68;
            end
        end
    end
endmodule
