// Test bench  

module proc_tb();  
reg clk_68,rst_68;
wire [31:0] mrd_d_68, mrd_i_68;  
wire [31:0] mwd_d_68, mwd_i_68;  
wire [31:0] mwa_d_68, mwa_i_68;  
wire [31:0] mra_d_68, mra_i_68;  
wire mwr_d_68, mwr_i_68;  
//proc DUT(clk,rst,mrd_i,mwd_i,mra_i,mwa_i,mwr_i,mrd_d,mwd_d,mra_d,mwa_d,mwr_d);  
proc DUT(clk_68,rst_68,mrd_i_68,mwd_i_68,mra_i_68,mwa_i_68,mwr_i_68,mrd_d_68,mwd_d_68,mra_d_68,mwa_d_68,mwr_d_68);  
ins_mem_68 m0(.clk_68(clk_68), .waddr_68(mwa_i_68), .wdata_68(mwd_i_68), .write_68(mwr_i_68), .raddr_68(mra_i_68),.rdata_68(mrd_i_68)); 
data_mem_68 m1(.clk_68(clk_68),.waddr_68(mwa_d_68),.wdata_68(mwd_d_68),.write_68(mwr_d_68),.raddr_68(mra_d_68),.rdata_68(mrd_d_68));

    initial   
        begin  
        clk_68 = 1'b0; 
        forever #5 clk_68 = ~clk_68;  
        end
     
    initial  
        begin  
        #2 rst_68 = 1'b1;  
        #5 rst_68 = 1'b0;
        end
 
    initial  
        begin  
        #2500 $finish();  
        end
         
endmodule  
