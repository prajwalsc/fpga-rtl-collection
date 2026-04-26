// MIPS Processor

module proc(clk_68,rst_68,mrd_i_68,mwd_i_68,mra_i_68,mwa_i_68,mwr_i_68,mrd_d_68,mwd_d_68,mra_d_68,mwa_d_68,mwr_d_68);  
  
input clk_68,rst_68;  
input [31:0] mrd_i_68,mrd_d_68;                 //// memory access to read data  
output [31:0] mwd_i_68,mwd_d_68;            //// memory access to  write data      
output [31:0] mra_i_68,mra_d_68;              //// memory access to  read address  
output [31:0] mwa_i_68,mwa_d_68;           //// memory access to  write address  
output mwr_i_68,mwr_d_68;                       //// memory access to  write enable  
 
// Intiating 32 bit wires  
wire [31:0] r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;  
 
 
// Intiating 32 bit wires  
wire [31:0] r10,r11,r12,r13,r14,r15,r16,r17,r18,r19;  
 
// Intiating 32 bit wires  
wire [31:0] r20,r21,r22,r23,r24,r25,r26,r27,r28,r29;  
 
// Intiating 32 bit wires  
wire [31:0] r30,r31;  
// Transferring data from one to another stages:  
wire [31:0] PC_in_fd_68;  
wire [31:0] NPC_fd_68;  
wire [31:0] IR_fd_68;  
wire PC_sel_fd_68;  
wire [31:0] sign_ext_de_68;  
wire [5:0]  opcode_de_68;  
wire [5:0]  src_reg_de_68;  
wire [5:0]  dest_reg_de_68;  
wire [5:0]  targ_reg_de_68;  
wire [31:0] a_de_68;  
wire [31:0] b_de_68;  
wire [31:0] alu_out_em_68;  
wire [31:0] alu_src_em_68;  
wire [5:0]  opcode_out_em_68;  
wire [5:0]  src_reg_out_em_68;  
wire [5:0]  dest_reg_out_em_68;  
wire [5:0]  targ_reg_out_em_68;  
wire [31:0] mem_out1_mr_68;  
wire [31:0] mem_out2_mr_68;  
wire [5:0]  opcode_out_mr_68;
wire [5:0]  src_reg_out_mr_68;  
wire [5:0]  dest_reg_out_mr_68;  
wire [5:0]  targ_reg_out_mr_68;  

reg [31:0] NPC_fd_f_68;  
reg PC_sel_fd_f_68;  
reg PC_in_fd_f_68;  
reg [31:0] IR_fd_f_68;  
reg [31:0] a_de_f_68;  
reg [31:0] b_de_f_68;  
reg [31:0] sign_ext_de_f_68,a_de_f_68,b_de_f_68;  
reg [5:0]  opcode_de_f_68,src_reg_de_f_68,dest_reg_de_f_68,targ_reg_de_f_68;  
reg [31:0] alu_out_em_f_68,alu_src_em_f_68;  
reg [5:0]  opcode_out_em_f_68,src_reg_out_em_f_68,dest_reg_out_em_f_68,targ_reg_out_em_f_68;  
reg [31:0] mem_out1_mr_f_68,mem_out2_mr_f_68,mem_out1_mr_ff_68;  
reg [5:0]  opcode_out_mr_f_68,src_reg_out_mr_f_68,dest_reg_out_mr_f_68,targ_reg_out_mr_f_68;  
reg [31:0] a_de_m_68,b_de_m_68;  
wire [31:0] alu_out_em_m_68,alu_src_em_m_68;  
parameter ADD  = 6'b110001;  
parameter LDW  = 6'b010111;  
parameter MUL  = 6'b100111;  
parameter BNE  = 6'b010110;  
parameter STW  = 6'b010101;  
parameter ADDI = 6'b000100;  
parameter SUBI = 6'b011111;  
parameter NOPE = 6'b111111;
parameter CALL = 6'b000011; 
initial  
begin  
a_de_m_68 = 0;  
b_de_m_68 = 0;  
end  
 
// initializing all values to zero,  
always @(posedge clk_68 or posedge rst_68)  
begin  
  if(rst_68)  
  begin  
    NPC_fd_f_68 <= 0;  
    PC_sel_fd_f_68 <= 0;  
    PC_in_fd_f_68 <= 0;  
    IR_fd_f_68 <= 0;  
    sign_ext_de_f_68 <= 0;   
    opcode_de_f_68   <= 0;   
    src_reg_de_f_68  <= 0;   
    dest_reg_de_f_68 <= 0;   
    targ_reg_de_f_68 <= 0;   
    a_de_f_68        <= 0;   
    b_de_f_68        <= 0;   
    alu_out_em_f_68      <= 0;   
    alu_src_em_f_68      <= 0;   
    opcode_out_em_f_68   <= 0;   
    src_reg_out_em_f_68  <= 0;   
    dest_reg_out_em_f_68 <= 0;   
    targ_reg_out_em_f_68 <= 0;   
    mem_out1_mr_f_68     <= 0;   
    mem_out2_mr_f_68     <= 0;   
    opcode_out_mr_f_68   <= 0;   
    src_reg_out_mr_f_68  <= 0;   
    dest_reg_out_mr_f_68 <= 0;   
    targ_reg_out_mr_f_68 <= 0;   
    mem_out1_mr_ff_68    <= 0;   
  end  
  else  
 
// at every clock data will be transferred to the next stage:  
  
  begin  
    NPC_fd_f_68 <= NPC_fd_68;  
    PC_sel_fd_f_68 <= PC_sel_fd_68;  
    PC_in_fd_f_68 <= PC_in_fd_68;  
    IR_fd_f_68 <= IR_fd_68;  
    sign_ext_de_f_68 <= sign_ext_de_68;  
    opcode_de_f_68   <= opcode_de_68;  
    src_reg_de_f_68  <= src_reg_de_68;  
    dest_reg_de_f_68 <= dest_reg_de_68;  
    targ_reg_de_f_68 <= targ_reg_de_68;  
    a_de_f_68        <= a_de_68;  
    b_de_f_68        <= b_de_68;  
    alu_out_em_f_68      <= alu_out_em_68;  
    alu_src_em_f_68      <= alu_src_em_68;  
    opcode_out_em_f_68   <= opcode_out_em_68;  
    src_reg_out_em_f_68  <= src_reg_out_em_68;  
    dest_reg_out_em_f_68 <= dest_reg_out_em_68;  
    targ_reg_out_em_f_68 <= targ_reg_out_em_68;  
    mem_out1_mr_f_68     <=  mem_out1_mr_68;  
    mem_out2_mr_f_68     <=  mem_out2_mr_68;  
    opcode_out_mr_f_68   <=  opcode_out_mr_68;  
    src_reg_out_mr_f_68  <=  src_reg_out_mr_68;  
    dest_reg_out_mr_f_68 <=  dest_reg_out_mr_68;  
    targ_reg_out_mr_f_68 <=  targ_reg_out_mr_68;  
    mem_out1_mr_ff_68     <=  mem_out1_mr_f_68;  
    end   
end

// initiating each and every modules to the main module  
fetch f(.clk_68(clk_68),.rst_68(rst_68),.mra_i_68(mra_i_68),.mrd_i_68(mrd_i_68),.PC_in_68(PC_in_fd_68),.NPC_68(NPC_fd_68),.IR_68 (IR_fd_68),.PC_sel_68(PC_sel_fd_68));  
decode d(.clk_68(clk_68),.rst_68(rst_68),.IR_68(IR_fd_f_68),.PC_68(NPC_fd_f_68),.a_68(a_de_68),.b_68(b_de_68),.NPC_68(PC_in_fd_68),.PC_sel_68(PC_sel_fd_68),.sign_ext_68(sign_ext_de_68),.opcode_68(opcode_de_68),.src_reg_68(src_reg_de_68),.dest_reg_68(dest_reg_de_68),.targ_reg_68(targ_reg_de_68),.r0(r0),.r1(r1),.r2(r2),.r3(r3),.r4(r4),.r5(r5),.r6(r6),.r7(r7),.r8(r8),.r9(r9),.r10(r10),.r11(r11),.r12(r12),.r13(r13),.r14(r14),.r15(r15),.r16(r16),.r17(r17),.r18(r18),.r19(r19),.r20(r20),.r21(r21),.r22(r22),.r23(r23),.r24(r24),.r25(r25),.r26(r26),.r27(r27),.r28(r28),.r29(r29),.r30(r30),.r31(r31));  
execute e(.clk_68(clk_68),.rst_68(rst_68),.opcode_68(opcode_de_f_68),.a_68(a_de_m_68),.b_68(b_de_m_68),.sign_ext_68(sign_ext_de_f_68),.alu_out_68(alu_out_em_68),.alu_src_68(alu_src_em_68),.opcode_out_68(opcode_out_em_68),.src_reg_68(src_reg_de_f_68),.dest_reg_68(dest_reg_de_f_68),.targ_reg_68(targ_reg_de_f_68),.src_reg_out_68(src_reg_out_em_68),.dest_reg_out_68(dest_reg_out_em_68),.targ_reg_out_68(targ_reg_out_em_68));  
memory_write m(.clk_68(clk_68),.rst_68(rst_68),.opcode_68(opcode_out_em_f_68),.src_reg_68(src_reg_out_em_f_68),.dest_reg_68(dest_reg_out_em_f_68),.targ_reg_68(targ_reg_out_em_f_68),.alu_out_68(alu_out_em_f_68),.alu_src_68(alu_src_em_f_68),.mem_out1_68(mem_out1_mr_68),.mem_out2_68(mem_out2_mr_68),.opcode_out_68(opcode_out_mr_68),.src_reg_out_68(src_reg_out_mr_68),.dest_reg_out_68(dest_reg_out_mr_68),.targ_reg_out_68(targ_reg_out_mr_68),.mwr_d_68(mwr_d_68),.mwd_d_68(mwd_d_68),.mwa_d_68(mwa_d_68),.mra_d_68(mra_d_68),.mrd_d_68(mrd_d_68),.r0(r0),.r1(r1),.r2(r2),.r3(r3),.r4(r4),.r5(r5),.r6(r6),.r7(r7),.r8(r8),.r9(r9),.r10(r10),.r11(r11),.r12(r12),.r13(r13),.r14(r14),.r15(r15),.r16(r16),.r17(r17),.r18(r18),.r19(r19), .r20(r20),.r21(r21),.r22(r22),.r23(r23),.r24(r24),.r25(r25),.r26(r26),.r27(r27),.r28(r28),.r29(r29),.r30(r30),.r31(r31));  
rw r(.clk_68(clk_68),.rst_68(rst_68), .opcode_68(opcode_out_mr_f_68), .src_reg_68(src_reg_out_mr_f_68),.dest_reg_68(dest_reg_out_mr_f_68),.targ_reg_68(targ_reg_out_mr_f_68),.mem_out1_68(mem_out1_mr_f_68),.mem_out2_68(mem_out2_mr_f_68),.r0(r0),.r1(r1),.r2(r2),.r3(r3),.r4(r4),.r5(r5),.r6(r6),.r7(r7),.r8(r8),.r9(r9),.r10(r10),.r11(r11),.r12(r12),.r13(r13),.r14(r14),.r15(r15),.r16(r16),.r17(r17), .r18(r18),.r19(r19), .r20(r20),.r21(r21),.r22(r22),.r23(r23),.r24(r24),.r25(r25),.r26(r26),.r27(r27),.r28(r28),.r29(r29),.r30(r30),.r31(r31));  

always @(*)  
begin  
a_de_m_68 = a_de_f_68;  
b_de_m_68 = b_de_f_68;

// decoding opcode and doing operation accordingly      
case(opcode_out_em_f_68)   
    CALL:  
    begin  
      case(opcode_de_f_68)
        ADD:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
      endcase  
    end  
    ADD:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
      endcase  
    end  
    MUL:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
      endcase  
    end  
    ADDI:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (dest_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (dest_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (dest_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
      endcase  
    end  
    SUBI:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (dest_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (dest_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (dest_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (dest_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_em_f_68 == src_reg_de_f_68 ) ? alu_out_em_f_68 : a_de_f_68;  
          b_de_m_68 = (targ_reg_out_em_f_68 == dest_reg_de_f_68) ? alu_out_em_f_68 : b_de_f_68;  
        end  
      endcase  
    end  
    LDW:  
    begin  
    end  
  endcase  
  
  case(opcode_out_mr_f_68)  
    ADD:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
      endcase  
    end  
    MUL:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
      endcase  
    end  
    ADDI:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
      endcase  
    end  
    SUBI:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;
        end  
        SUBI:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
      endcase  
    end  
    LDW:  
    begin  
      case(opcode_de_f_68)  
        ADD:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        MUL:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        ADDI:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        SUBI:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        LDW:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
        end  
        STW:  
        begin  
          a_de_m_68 = (dest_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (dest_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
        BNE:  
        begin  
          a_de_m_68 = (targ_reg_out_mr_f_68 == src_reg_de_f_68 ) ? mem_out1_mr_f_68 : a_de_m_68;  
          b_de_m_68 = (targ_reg_out_mr_f_68 == dest_reg_de_f_68) ? mem_out1_mr_f_68 : b_de_m_68;  
        end  
      endcase  
    end  
  endcase
end  
 
endmodule