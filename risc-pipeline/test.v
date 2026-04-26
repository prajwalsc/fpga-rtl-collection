// Combining all these modules together:  
//`include "fetch.v"  
//`include "decode.v"  
//`include "execute.v"  
//`include "mw.v"  
//`include "wb.v"  
  
module proc(clk_51,rst_51,mrd_i_51,mwd_i_51,mra_i_51,mwa_i_51,mwr_i_51,mrd_d_51,mwd_d_51,mra_d_51,mwa_d_51,mwr_d_51);  
  
input clk_51,rst_51;  
input [31:0] mrd_i_51,mrd_d_51;                 //// memory access to read data  
output [31:0] mwd_i_51,mwd_d_51;            //// memory access to  write data      
output [31:0] mra_i_51,mra_d_51;              //// memory access to  read address  
output [31:0] mwa_i_51,mwa_d_51;           //// memory access to  write address  
output mwr_i_51,mwr_d_51;                       //// memory access to  write enable  
 
// Intiating 32 bit wires  
wire [31:0] r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;  
 
 
// Intiating 32 bit wires  
wire [31:0] r10,r11,r12,r13,r14,r15,r16,r17,r18,r19;  
 
// Intiating 32 bit wires  
wire [31:0] r20,r21,r22,r23,r24,r25,r26,r27,r28,r29;  
 
// Intiating 32 bit wires  
wire [31:0] r30,r31;  
// Transferring data from one to another stages:  
wire [31:0] PC_in_fd_51;  
wire [31:0] NPC_fd_51;  
wire [31:0] IR_fd_51;  
wire PC_sel_fd_51;  
wire [31:0] sign_ext_de_51;  
wire [5:0]  opcode_de_51;  
wire [5:0]  src_reg_de_51;  
wire [5:0]  dest_reg_de_51;  
wire [5:0]  targ_reg_de_51;  
wire [31:0] a_de_51;  
wire [31:0] b_de_51;  
wire [31:0] alu_out_em_51;  
wire [31:0] alu_src_em_51;  
wire [5:0]  opcode_out_em_51;  
wire [5:0]  src_reg_out_em_51;  
wire [5:0]  dest_reg_out_em_51;  
wire [5:0]  targ_reg_out_em_51;  
wire [31:0] mem_out1_mr_51;  
wire [31:0] mem_out2_mr_51;  
wire [5:0]  opcode_out_mr_51;
wire [5:0]  src_reg_out_mr_51;  
wire [5:0]  dest_reg_out_mr_51;  
wire [5:0]  targ_reg_out_mr_51;  
// Till the clock arrives this regs stores the values till that time  
reg [31:0] NPC_fd_f_51;  
reg PC_sel_fd_f_51;  
reg PC_in_fd_f_51;  
reg [31:0] IR_fd_f_51;  
reg [31:0] a_de_f_51;  
reg [31:0] b_de_f_51;  
reg [31:0] sign_ext_de_f_51,a_de_f_51,b_de_f_51;  
reg [5:0]  opcode_de_f_51,src_reg_de_f_51,dest_reg_de_f_51,targ_reg_de_f_51;  
reg [31:0] alu_out_em_f_51,alu_src_em_f_51;  
reg [5:0]  opcode_out_em_f_51,src_reg_out_em_f_51,dest_reg_out_em_f_51,targ_reg_out_em_f_51;  
reg [31:0] mem_out1_mr_f_51,mem_out2_mr_f_51,mem_out1_mr_ff_51;  
reg [5:0]  opcode_out_mr_f_51,src_reg_out_mr_f_51,dest_reg_out_mr_f_51,targ_reg_out_mr_f_51;  
reg [31:0] a_de_m_51,b_de_m_51;  
wire [31:0] alu_out_em_m_51,alu_src_em_m_51;  
parameter ADD  = 6'b110001;  
parameter LDW  = 6'b010111;  
parameter MUL  = 6'b100111;  
parameter BNE  = 6'b010110;  
parameter STW  = 6'b010101;  
parameter ADDI = 6'b000100;  
parameter SUBI = 6'b011111;  
parameter NOPE = 6'b111111; 
initial  
begin  
a_de_m_51 = 0;  
b_de_m_51 = 0;  
end  
 
// initializing all values to zero,  
always @(posedge clk_51 or posedge rst_51)  
begin  
  if(rst_51)  
  begin  
    NPC_fd_f_51 <= 0;  
    PC_sel_fd_f_51 <= 0;  
    PC_in_fd_f_51 <= 0;  
    IR_fd_f_51 <= 0;  
    sign_ext_de_f_51 <= 0;   
    opcode_de_f_51   <= 0;   
    src_reg_de_f_51  <= 0;   
    dest_reg_de_f_51 <= 0;   
    targ_reg_de_f_51 <= 0;   
    a_de_f_51        <= 0;   
    b_de_f_51        <= 0;   
    alu_out_em_f_51      <= 0;   
    alu_src_em_f_51      <= 0;   
    opcode_out_em_f_51   <= 0;   
    src_reg_out_em_f_51  <= 0;   
    dest_reg_out_em_f_51 <= 0;   
    targ_reg_out_em_f_51 <= 0;   
    mem_out1_mr_f_51     <= 0;   
    mem_out2_mr_f_51     <= 0;   
    opcode_out_mr_f_51   <= 0;   
    src_reg_out_mr_f_51  <= 0;   
    dest_reg_out_mr_f_51 <= 0;   
    targ_reg_out_mr_f_51 <= 0;   
    mem_out1_mr_ff_51    <= 0;   
  end  
  else  
 
// at every clock data will be transferred to the next stage:  
  
  begin  
    NPC_fd_f_51 <= NPC_fd_51;  
    PC_sel_fd_f_51 <= PC_sel_fd_51;  
    PC_in_fd_f_51 <= PC_in_fd_51;  
    IR_fd_f_51 <= IR_fd_51;  
    sign_ext_de_f_51 <= sign_ext_de_51;  
    opcode_de_f_51   <= opcode_de_51;  
    src_reg_de_f_51  <= src_reg_de_51;  
    dest_reg_de_f_51 <= dest_reg_de_51;  
    targ_reg_de_f_51 <= targ_reg_de_51;  
    a_de_f_51        <= a_de_51;  
    b_de_f_51        <= b_de_51;  
    alu_out_em_f_51      <= alu_out_em_51;  
    alu_src_em_f_51      <= alu_src_em_51;  
    opcode_out_em_f_51   <= opcode_out_em_51;  
    src_reg_out_em_f_51  <= src_reg_out_em_51;  
    dest_reg_out_em_f_51 <= dest_reg_out_em_51;  
    targ_reg_out_em_f_51 <= targ_reg_out_em_51;  
    mem_out1_mr_f_51     <=  mem_out1_mr_51;  
    mem_out2_mr_f_51     <=  mem_out2_mr_51;  
    opcode_out_mr_f_51   <=  opcode_out_mr_51;  
    src_reg_out_mr_f_51  <=  src_reg_out_mr_51;  
    dest_reg_out_mr_f_51 <=  dest_reg_out_mr_51;  
    targ_reg_out_mr_f_51 <=  targ_reg_out_mr_51;  
    mem_out1_mr_ff_51     <=  mem_out1_mr_f_51;  
    end   
end

// initiating each and every modules to the main module  
fetch 
f(.clk_51(clk_51),.rst_51(rst_51),.mra_i_51(mra_i_51),.mrd_i_51(mrd_i_51),.PC_in_51(PC_in_fd_51),.NPC_51
(NPC_fd_51),.IR_51 (IR_fd_51),.PC_sel_51(PC_sel_fd_51));  
decode d(.clk_51(clk_51),.rst_51(rst_51),.IR_51(IR_fd_f_51),.PC_51(NPC_fd_f_51),.a_51(a_de_51),.b_51(b_de_51),.NPC_51(PC_in_fd_51),.PC_sel_51(PC_sel_fd_51),.sign_ext_51(sign_ext_de_51),.opcode_51(opcode_de_51),.src_reg_51(src_reg_de_51),.dest_reg_51(dest_reg_de_51),.targ_reg_51(targ_reg_de_51),.r0(r0),.r1(r1),.r2(r2),.r3(r3),.r4(r4),.r5(r5),.r6(r6),.r7(r7),.r8(r8),.r9(r9),.r10(r10),.r11(r11), 
.r12(r12),.r13(r13),.r14(r14),.r15(r15),.r16(r16),.r17(r17),.r18(r18),.r19(r19), 
.r20(r20),.r21(r21),.r22(r22),.r23(r23),.r24(r24),.r25(r25),.r26(r26),.r27(r27),.r28(r28),.r29(r29),.r30(r30),.r31(r31)
);  
execute 
e(.clk_51(clk_51),.rst_51(rst_51),.opcode_51(opcode_de_f_51),.a_51(a_de_m_51),.b_51(b_de_m_51),.sign_ext_51(sign_ext_de_f_51),.alu_out_51(alu_out_em_51),.alu_src_51(alu_src_em_51),.opcode_out_51(opcode_out_em_51),.src_reg_5
1(src_reg_de_f_51),.dest_reg_51(dest_reg_de_f_51),.targ_reg_51(targ_reg_de_f_51),.src_reg_out_51(src_reg_out_em_51),.dest_reg_
out_51(dest_reg_out_e m_51),.targ_reg_out_51(targ_reg_out_em_51));  
memory_write 
m(.clk_51(clk_51),.rst_51(rst_51),.opcode_51(opcode_out_em_f_51),.src_reg_51(src_reg_out_em_f_51),.dest_reg_51(dest_reg_out_em_f_51),.targ_reg_51(targ_reg_out_em_f_51),.alu_out_51(alu_out_em_f_51),.alu_src_51(alu_src_em_f_51),.
mem_out1_51(mem_out1_mr_51),.mem_out2_51(mem_out2_mr_51),.opcode_out_51(opcode_out_mr_51),.src_reg_out_51(src_reg
_out_mr_51),.dest_reg_out_51(dest_reg_out_mr_51),.targ_reg_out_51(targ_reg_out_mr_51),.mwr_d_51(mwr_d_51),.mwd_d_51(mwd
_d_51),.mwa_d_51(mwa_d_51),.mra_d_51(mra_d_51),.mrd_d_51(mrd_d_51),.r0(r0),.r1(r1),.r2(r2),.r3(r3),.r4(r4),.r5(r5),.r6(r6),.r7(r7),
.r8(r8),.r9(r9),.r10(r10),.r11(r11),.r12(r12),.r13(r13),.r14(r14),.r15(r15),.r16(r16),.r17(r17),.r18(r18),.r19(r19), .r20(r20),.r21(r21),.r22(r22),.r23(r23),.r24(r24),.r25(r25),.r26(r26),.r27(r27),.r28(r28),.r29(r29),.r30(r30),.r31(r31)
);  
rw 
r(.clk_51(clk_51),.rst_51(rst_51), .opcode_51(opcode_out_mr_f_51), .src_reg_51(src_reg_out_mr_f_51),.dest_reg_51(dest_reg_out_mr_f_51),.targ_reg_51(targ_reg_out_mr_f_51),.mem_out1_51(mem_out1_mr_f_51),.mem_out2_51(mem_out2_mr_f_51),.r0(r0),.r1(r1),.r2(r2),.r3(r3),.r4(r4),.r5(r5),.r6(r6),.r7(r7),.r8(r8),.r9(r9),.r10(r10),.r11(r11),.r12(r12),.r13(r13),.r14(r14),.r15(r15)
,.r16(r16),.r17(r17), 
.r18(r18),.r19(r19), 
.r20(r20),.r21(r21),.r22(r22),.r23(r23),.r24(r24),.r25(r25),.r26(r26),.r27(r27),.r28(r28),.r29(r29),.r30(r30),.r31(r31)
);  

always @(*)  
begin  
a_de_m_51 = a_de_f_51;  
b_de_m_51 = b_de_f_51;

// decoding opcode and doing operation accordingly      
case(opcode_out_em_f_51)   
    CALL:  
    begin  
      case(opcode_de_f_51)
        ADD:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
      endcase  
    end  
    ADD:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
      endcase  
    end  
    MUL:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
      endcase  
    end  
    ADDI:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (dest_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (dest_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (dest_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
      endcase  
    end  
    SUBI:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (dest_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (dest_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (dest_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (dest_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_em_f_51 == src_reg_de_f_51 ) ? alu_out_em_f_51 : a_de_f_51;  
          b_de_m_51 = (targ_reg_out_em_f_51 == dest_reg_de_f_51) ? alu_out_em_f_51 : b_de_f_51;  
        end  
      endcase  
    end  
    LDW:  
    begin  
    end  
  endcase  
  
  case(opcode_out_mr_f_51)  
    ADD:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
      endcase  
    end  
    MUL:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
      endcase  
    end  
    ADDI:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
      endcase  
    end  
    SUBI:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;
        end  
        SUBI:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
      endcase  
    end  
    LDW:  
    begin  
      case(opcode_de_f_51)  
        ADD:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        MUL:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        ADDI:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        SUBI:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        LDW:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
        end  
        STW:  
        begin  
          a_de_m_51 = (dest_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (dest_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
        BNE:  
        begin  
          a_de_m_51 = (targ_reg_out_mr_f_51 == src_reg_de_f_51 ) ? mem_out1_mr_f_51 : a_de_m_51;  
          b_de_m_51 = (targ_reg_out_mr_f_51 == dest_reg_de_f_51) ? mem_out1_mr_f_51 : b_de_m_51;  
        end  
      endcase  
    end  
  endcase
end  
 
endmodule