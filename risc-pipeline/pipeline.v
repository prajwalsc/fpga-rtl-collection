// Pipelining
// 1st Stage of Pipeline: // ************* Fetch Stage*************  
  
module fetch(clk_68,rst_68,mra_i_68,mrd_i_68,PC_in_68,NPC_68,IR_68,PC_sel_68);  
input clk_68,rst_68;       
input PC_sel_68;                          
input [31:0] mrd_i_68;                      
input [31:0] PC_in_68;                      
output reg [31:0] NPC_68;               
output reg [31:0] mra_i_68;  
output [31:0] IR_68;    
reg [31:0] PC= 32'h0;    

assign IR_68 = mrd_i_68;   
  
  always @(posedge clk_68 or posedge rst_68)  
    begin  
        if(rst_68)  
            begin  
            PC <= 32'h0;
            mra_i_68 <= 32'h0;  
            NPC_68 <= 32'h0;
            end  
        else  
    begin    
            PC <= PC_sel_68 ? PC_in_68 : PC + 4;
            mra_i_68 <= PC;
            NPC_68 <= PC; 
       end  
    end
 
endmodule  
	
	
	
// 2nd Stage of Pipeline: // *************Decode Stage*************  
 
module decode(clk_68, rst_68, IR_68, PC_68, a_68, b_68,NPC_68,PC_sel_68,sign_ext_68,opcode_68,src_reg_68,dest_reg_68,targ_reg_68, r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21,r22,r23,r24,r25,r26,r27,r28,r29,r30,r31);  
  
input clk_68,rst_68;  
input [31:0] IR_68;  
input [31:0] PC_68;  
output reg [31:0] a_68,b_68;  
output reg [31:0] NPC_68;  
output reg PC_sel_68;  
output reg [31:0] sign_ext_68;  
output [5:0] opcode_68;  
output [5:0] src_reg_68;  
output [5:0] dest_reg_68;  
output [5:0] targ_reg_68;

input [31:0] r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;  
input [31:0] r10,r11,r12,r13,r14,r15,r16,r17,r18,r19;  
input [31:0] r20,r21,r22,r23,r24,r25,r26,r27,r28,r29;  
input [31:0] r30,r31;  
 
wire [5:0] acce;  
 
parameter R0 =  5'b00000;  
parameter R1 =  5'b00001;  
parameter R2 =  5'b00010;  
parameter R3 =  5'b00011;  
parameter R4 =  5'b00100;  
parameter R5 =  5'b00101;  
parameter R6 =  5'b00110;  
parameter R7 =  5'b00111;  
parameter R8 =  5'b01000;  
parameter R9 =  5'b01001;  
parameter R10 = 5'b01010;  
parameter R11 = 5'b01011;  
parameter R12 = 5'b01100;  
parameter R13 = 5'b01101;  
parameter R14 = 5'b01110;  
parameter R15 = 5'b01111;  
parameter R16 = 5'b10000;  
parameter R17 = 5'b10001;  
parameter R18 = 5'b10010;  
parameter R19 = 5'b10011;  
parameter R20 = 5'b10100;  
parameter R21 = 5'b10101;  
parameter R22 = 5'b10110;  
parameter R23 = 5'b10111;  
parameter R24 = 5'b11000;  
parameter R25 = 5'b11001;  
parameter R26 = 5'b11010;  
parameter R27 = 5'b11011;  
parameter R28 = 5'b11100;  
parameter R29 = 5'b11101;  
parameter R30 = 5'b11110;  
parameter R31 = 5'b11111;  
// Each of the MIPS instructions are have predefined 6-bit hex code 
parameter ADD  = 6'b110001;// for adding two regs and stores value reg  
parameter LDW  = 6'b010111;// load data from memory to reg  
parameter MUL  = 6'b100111;// multiply two regs  
parameter BLT  = 6'b010110;// it will branch if less than other one  
parameter STW  = 6'b010101;// stores data from reg to mem  
parameter BR   = 6'b000110;// unconditional branch  
parameter ADDI = 6'b000100;// addition of immediate data to reg  
parameter BEQ  = 6'b100110;// Branch if the values are equal  
parameter NOPE = 6'b111111;// special instruction which do no operation  
  
assign opcode_68 = rst_68 ? 6'b000000 : IR_68[5:0];  
assign src_reg_68 = rst_68 ? 5'b000000 : IR_68[31:27];  
assign dest_reg_68 = rst_68 ? 5'b000000 : IR_68[26:22];  
assign targ_reg_68 = rst_68 ? 5'b000000 : IR_68[21:17];  
assign j = rst_68 ? 5'b000000 : IR_68[16:11];  
  
always @(*) 
begin  
  if(rst_68)  
  begin  
    NPC_68 = 0;  
    PC_sel_68 = 0;  
    sign_ext_68 = 0;  
    a_68= 0;  
    b_68= 0;  
  end   
  
  else  
  begin  
  PC_sel_68 = 1'b0;  
    case(opcode_68)  
      ADD:  
      begin  
 
        case(src_reg_68)  
          R0 : a_68 = r0;  
          R1 : a_68 = r1;  
          R2 : a_68 = r2;  
          R3 : a_68 = r3;  
          R4 : a_68 = r4;  
          R5 : a_68 = r5;  
          R6 : a_68 = r6;  
          R7 : a_68 = r7;  
          R8 : a_68 = r8;  
          R9 : a_68 = r9;  
          R10 : a_68 = r10;  
          R11 : a_68 = r11;  
          R12 : a_68 = r12;  
          R13 : a_68 = r13;  
          R14 : a_68 = r14;  
          R15 : a_68 = r15;  
          R16 : a_68 = r16;  
          R17 : a_68 = r17;  
          R18 : a_68 = r18;  
          R19 : a_68 = r19;  
          R20 : a_68 = r20;  
          R21 : a_68 = r21;  
          R22 : a_68 = r22;  
          R23 : a_68 = r23;  
          R24 : a_68 = r24;  
          R25 : a_68 = r25;  
          R26 : a_68 = r26;  
          R27 : a_68 = r27;  
          R28 : a_68 = r28;  
          R29 : a_68 = r29;  
          R30 : a_68 = r30;  
          R31 : a_68 = r31;  
        endcase  
  
  
 
case(dest_reg_68)  
          R0 : b_68 = r0;  
          R1 : b_68 = r1;  
          R2 : b_68 = r2;  
          R3 : b_68 = r3;  
          R4 : b_68 = r4;  
          R5 : b_68 = r5;  
          R6 : b_68 = r6;  
          R7 : b_68 = r7;  
          R8 : b_68 = r8;  
          R9 : b_68 = r9;  
          R10 : b_68 = r10;  
          R11 : b_68 = r11;  
          R12 : b_68 = r12;  
          R13 : b_68 = r13;  
          R14 : b_68 = r14;  
          R15 : b_68 = r15;  
          R16 : b_68 = r16;  
          R17 : b_68 = r17;  
          R18 : b_68 = r18;  
          R19 : b_68 = r19;  
          R20 : b_68 = r20;  
          R21 : b_68 = r21;  
          R22 : b_68 = r22;  
          R23 : b_68 = r23;  
          R24 : b_68 = r24;  
          R25 : b_68 = r25;  
          R26 : b_68 = r26;  
          R27 : b_68 = r27;  
          R28 : b_68 = r28;  
          R29 : b_68 = r29;  
          R30 : b_68 = r30;  
          R31 : b_68 = r31;  
        endcase  
      end  
      LDW:  
      begin  
        case(src_reg_68)  
          R0 : a_68 = r0;  
          R1 : a_68 = r1;  
          R2 : a_68 = r2;  
          R3 : a_68 = r3;  
          R4 : a_68 = r4;  
          R5 : a_68 = r5;  
          R6 : a_68 = r6;  
          R7 : a_68 = r7;  
          R8 : a_68 = r8;  
          R9 : a_68 = r9;  
          R10 : a_68 = r10;  
          R11 : a_68 = r11;  
          R12 : a_68 = r12;  
          R13 : a_68 = r13;  
          R14 : a_68 = r14;  
          R15 : a_68 = r15;  
          R16 : a_68 = r16;  
          R17 : a_68 = r17; 
          R18 : a_68 = r18;  
          R19 : a_68 = r19;  
          R20 : a_68 = r20;  
          R21 : a_68 = r21;  
          R22 : a_68 = r22;  
          R23 : a_68 = r23;  
          R24 : a_68 = r24;  
          R25 : a_68 = r25;  
          R26 : a_68 = r26;  
          R27 : a_68 = r27;  
          R28 : a_68 = r28;  
          R29 : a_68 = r29;  
          R30 : a_68 = r30;  
          R31 : a_68 = r31;  
        endcase  
        a_68 = (src_reg_68 == 3) ? r3 : (src_reg_68 == 5) ? r5 : 0;  // $r3 or $r5
        b_68 = 0;
      end  
      MUL:  
      begin  
        case(src_reg_68)  
          R0 : a_68 = r0;  
          R1 : a_68 = r1;  
          R2 : a_68 = r2;  
          R3 : a_68 = r3;  
          R4 : a_68 = r4;  
          R5 : a_68 = r5;  
          R6 : a_68 = r6;  
          R7 : a_68 = r7;  
          R8 : a_68 = r8;  
          R9 : a_68 = r9;  
          R10 : a_68 = r10;  
          R11 : a_68 = r11;  
          R12 : a_68 = r12;  
          R13 : a_68 = r13;  
          R14 : a_68 = r14;  
          R15 : a_68 = r15;  
          R16 : a_68 = r16;  
          R17 : a_68 = r17;  
          R18 : a_68 = r18;  
          R19 : a_68 = r19;  
          R20 : a_68 = r20;  
          R21 : a_68 = r21;  
          R22 : a_68 = r22;  
          R23 : a_68 = r23;  
          R24 : a_68 = r24;  
          R25 : a_68 = r25;  
          R26 : a_68 = r26;  
          R27 : a_68 = r27;  
          R28 : a_68 = r28;  
          R29 : a_68 = r29;  
          R30 : a_68 = r30;  
          R31 : a_68 = r31;  
        endcase  
        case(dest_reg_68)  
          R0 : b_68 = r0;  
          R1 : b_68 = r1;  
          R2 : b_68 = r2;  
          R3 : b_68 = r3;  
          R4 : b_68 = r4;  
          R5 : b_68 = r5;  
          R6 : b_68 = r6;  
          R7 : b_68 = r7;  
          R8 : b_68 = r8;  
          R9 : b_68 = r9;  
          R10 : b_68 = r10;  
          R11 : b_68 = r11;  
          R12 : b_68 = r12;  
          R13 : b_68 = r13;  
          R14 : b_68 = r14;  
          R15 : b_68 = r15;  
          R16 : b_68 = r16;  
          R17 : b_68 = r17;  
          R18 : b_68 = r18;  
          R19 : b_68 = r19;  
          R20 : b_68 = r20;  
          R21 : b_68 = r21;  
          R22 : b_68 = r22;  
          R23 : b_68 = r23;  
          R24 : b_68 = r24;  
          R25 : b_68 = r25;  
          R26 : b_68 = r26;  
          R27 : b_68 = r27;  
          R28 : b_68 = r28;  
          R29 : b_68 = r29;  
          R30 : b_68 = r30;  
          R31 : b_68 = r31;  
        endcase  
      end  
      BLT:  
      begin  
        case(src_reg_68)  
          R0 : a_68 = r0;  
          R1 : a_68 = r1;  
          R2 : a_68 = r2;  
          R3 : a_68 = r3;  
          R4 : a_68 = r4;  
          R5 : a_68 = r5;  
          R6 : a_68 = r6;  
          R7 : a_68 = r7;  
          R8 : a_68 = r8;  
          R9 : a_68 = r9;  
          R10 : a_68 = r10;  
          R11 : a_68 = r11;  
          R12 : a_68 = r12;  
          R13 : a_68 = r13;  
          R14 : a_68 = r14;  
          R15 : a_68 = r15;  
          R16 : a_68 = r16;  
          R17 : a_68 = r17;  
          R18 : a_68 = r18;  
          R19 : a_68 = r19;  
          R20 : a_68 = r20;  
          R21 : a_68 = r21;  
          R22 : a_68 = r22;  
          R23 : a_68 = r23;  
          R24 : a_68 = r24;  
          R25 : a_68 = r25;  
          R26 : a_68 = r26;  
          R27 : a_68 = r27;  
          R28 : a_68 = r28;  
          R29 : a_68 = r29;  
          R30 : a_68 = r30;  
          R31 : a_68 = r31;  
        endcase  
        case(dest_reg_68)  
          R0 : b_68 = r0;  
          R1 : b_68 = r1;  
          R2 : b_68 = r2;  
          R3 : b_68 = r3;  
          R4 : b_68 = r4;  
          R5 : b_68 = r5;  
          R6 : b_68 = r6;  
          R7 : b_68 = r7;  
          R8 : b_68 = r8;  
          R9 : b_68 = r9;  
          R10 : b_68 = r10;  
          R11 : b_68 = r11;  
          R12 : b_68 = r12;  
          R13 : b_68 = r13;  
          R14 : b_68 = r14;  
          R15 : b_68 = r15;  
          R16 : b_68 = r16;  
          R17 : b_68 = r17;  
          R18 : b_68 = r18;  
          R19 : b_68 = r19;  
          R20 : b_68 = r20;  
          R21 : b_68 = r21;  
          R22 : b_68 = r22;  
          R23 : b_68 = r23;  
          R24 : b_68 = r24;  
          R25 : b_68 = r25;  
          R26 : b_68 = r26;  
          R27 : b_68 = r27;  
          R28 : b_68 = r28;  
          R29 : b_68 = r29;  
          R30 : b_68 = r30;  
          R31 : b_68 = r31;  
        endcase  
        sign_ext_68 = IR_68[21] ? {16'hFFFF,IR_68[21:6]} : {16'h0000,IR_68[21:6]};  
        NPC_68 = (a_68<b_68) ? (PC_68 - sign_ext_68) : PC_68;  
        PC_sel_68 = 1'b1;    
      end  
      STW:  
      begin  
        case(src_reg_68)  
          R0 : a_68 = r0;  
          R1 : a_68 = r1;  
          R2 : a_68 = r2;  
          R3 : a_68 = r3;  
          R4 : a_68 = r4;  
          R5 : a_68 = r5;  
          R6 : a_68 = r6;  
          R7 : a_68 = r7;  
          R8 : a_68 = r8;  
          R9 : a_68 = r9;  
          R10 : a_68 = r10;  
          R11 : a_68 = r11;  
          R12 : a_68 = r12;  
          R13 : a_68 = r13;  
          R14 : a_68 = r14;  
          R15 : a_68 = r15;  
          R16 : a_68 = r16;  
          R17 : a_68 = r17;  
          R18 : a_68 = r18;  
          R19 : a_68 = r19;  
          R20 : a_68 = r20;  
          R21 : a_68 = r21;  
          R22 : a_68 = r22;  
          R23 : a_68 = r23;  
          R24 : a_68 = r24;  
          R25 : a_68 = r25;  
          R26 : a_68 = r26;  
          R27 : a_68 = r27;  
          R28 : a_68 = r28;  
          R29 : a_68 = r29;  
          R30 : a_68 = r30;  
          R31 : a_68 = r31;  
        endcase  
        case(dest_reg_68)  
          R0 : b_68 = r0;  
          R1 : b_68 = r1;  
          R2 : b_68 = r2;  
          R3 : b_68 = r3;  
          R4 : b_68 = r4;  
          R5 : b_68 = r5;  
          R6 : b_68 = r6;  
          R7 : b_68 = r7;  
          R8 : b_68 = r8;  
          R9 : b_68 = r9;  
          R10 : b_68 = r10;  
          R11 : b_68 = r11;  
          R12 : b_68 = r12;  
          R13 : b_68 = r13;  
          R14 : b_68 = r14;  
          R15 : b_68 = r15;  
          R16 : b_68 = r16;  
          R17 : b_68 = r17;  
          R18 : b_68 = r18;  
          R19 : b_68 = r19;  
          R20 : b_68 = r20;  
          R21 : b_68 = r21;  
          R22 : b_68 = r22;  
          R23 : b_68 = r23;  
          R24 : b_68 = r24;  
          R25 : b_68 = r25;  
          R26 : b_68 = r26;  
          R27 : b_68 = r27;  
          R28 : b_68 = r28;  
          R29 : b_68 = r29;  
          R30 : b_68 = r30;  
          R31 : b_68 = r31;  
        endcase  
        sign_ext_68 = IR_68[21] ? {16'hFFFF,IR_68[21:6]} : {16'h0000,IR_68[21:6]};  
      end  
      BR:  
      begin  
        sign_ext_68 = IR_68[21] ? {16'hFFFF,IR_68[21:6]} : {16'h0000,IR_68[21:6]};  
        NPC_68 = PC_68 - sign_ext_68;  
        PC_sel_68 = 1'b1;  
      end  
      ADDI:  
      begin  
        case(src_reg_68)  
          R0 : a_68 = r0;  
          R1 : a_68 = r1;  
          R2 : a_68 = r2;  
          R3 : a_68 = r3;  
          R4 : a_68 = r4;  
          R5 : a_68 = r5;  
          R6 : a_68 = r6;  
          R7 : a_68 = r7;  
          R8 : a_68 = r8;  
          R9 : a_68 = r9;  
          R10 : a_68 = r10;  
          R11 : a_68 = r11;  
          R12 : a_68 = r12;  
          R13 : a_68 = r13;  
          R14 : a_68 = r14;  
          R15 : a_68 = r15;  
          R16 : a_68 = r16;  
          R17 : a_68 = r17;  
          R18 : a_68 = r18;  
          R19 : a_68 = r19;  
          R20 : a_68 = r20;  
          R21 : a_68 = r21;  
          R22 : a_68 = r22;  
          R23 : a_68 = r23;  
          R24 : a_68 = r24;  
          R25 : a_68 = r25;  
          R26 : a_68 = r26;  
          R27 : a_68 = r27;  
          R28 : a_68 = r28;  
          R29 : a_68 = r29;  
          R30 : a_68 = r30;  
          R31 : a_68 = r31;  
        endcase  
        sign_ext_68 = IR_68[21] ? {16'hFFFF,IR_68[21:6]} : {16'h0000,IR_68[21:6]};  
      end  
      BEQ :  
      begin  
        case(src_reg_68)  
          R0 : a_68 = r0;  
          R1 : a_68 = r1;  
          R2 : a_68 = r2;  
          R3 : a_68 = r3;  
          R4 : a_68 = r4;  
          R5 : a_68 = r5;  
          R6 : a_68 = r6;  
          R7 : a_68 = r7;  
          R8 : a_68 = r8;  
          R9 : a_68 = r9;  
          R10 : a_68 = r10;  
          R11 : a_68 = r11;  
          R12 : a_68 = r12;  
          R13 : a_68 = r13;  
          R14 : a_68 = r14;  
          R15 : a_68 = r15;  
          R16 : a_68 = r16;  
          R17 : a_68 = r17;  
          R18 : a_68 = r18;  
          R19 : a_68 = r19;  
          R20 : a_68 = r20;  
          R21 : a_68 = r21;  
          R22 : a_68 = r22;  
          R23 : a_68 = r23;  
          R24 : a_68 = r24;  
          R25 : a_68 = r25;  
          R26 : a_68 = r26;  
          R27 : a_68 = r27;  
          R28 : a_68 = r28;  
          R29 : a_68 = r29;  
          R30 : a_68 = r30;  
          R31 : a_68 = r31;  
        endcase  
        case(dest_reg_68)  
          R0 : b_68 = r0;  
          R1 : b_68 = r1;  
          R2 : b_68 = r2;  
          R3 : b_68 = r3;  
          R4 : b_68 = r4;  
          R5 : b_68 = r5;  
          R6 : b_68 = r6;  
          R7 : b_68 = r7;  
          R8 : b_68 = r8;  
          R9 : b_68 = r9;  
          R10 : b_68 = r10;  
          R11 : b_68 = r11;  
          R12 : b_68 = r12;  
          R13 : b_68 = r13;  
          R14 : b_68 = r14;  
          R15 : b_68 = r15;  
          R16 : b_68 = r16;  
          R17 : b_68 = r17;  
          R18 : b_68 = r18;  
          R19 : b_68 = r19;  
          R20 : b_68 = r20;  
          R21 : b_68 = r21;  
          R22 : b_68 = r22;  
          R23 : b_68 = r23;  
          R24 : b_68 = r24;  
          R25 : b_68 = r25;  
          R26 : b_68 = r26;  
          R27 : b_68 = r27;  
          R28 : b_68 = r28;  
          R29 : b_68 = r29;  
          R30 : b_68 = r30;  
          R31 : b_68 = r31;  
        endcase  
        sign_ext_68 = IR_68[21] ? {16'hFFFF,IR_68[21:6]} : {16'h0000,IR_68[21:6]};  
        NPC_68 = (a_68==b_68) ? (PC_68 - sign_ext_68) : PC_68;  
        PC_sel_68 = (a_68==b_68) ? 1'b1 : 1'b0;  
      end  
  
      NOPE:  
      begin  
      end  
    endcase  
  end  
  end  
endmodule  
 
// 3rd Stage of Pipeline: // ************* Execution Stage*************  
  
module execute(clk_68,rst_68,opcode_68,a_68,b_68,sign_ext_68,alu_out_68,alu_src_68,opcode_out_68,src_reg_68, dest_reg_68, targ_reg_68,src_reg_out_68,dest_reg_out_68,targ_reg_out_68);  
  
input clk_68,rst_68;  
input [5:0] opcode_68;  
input [5:0] src_reg_68,dest_reg_68,targ_reg_68;  
input [31:0] a_68,b_68,sign_ext_68;  
output [5:0] opcode_out_68;  
output reg [31:0] alu_out_68;  
output [31:0] alu_src_68;  
output [5:0] src_reg_out_68,dest_reg_out_68,targ_reg_out_68;
 
// Each of the MIPS instructions are have predefined 6-bit hex code 
parameter ADD  = 6'b110001;// for adding two regs and stores value reg  
parameter LDW  = 6'b010111;// load data from memory to reg  
parameter MUL  = 6'b100111;// multiply two regs  
parameter BLT  = 6'b010110;// it will branch if less than other one  
parameter STW  = 6'b010101;// stores data from reg to mem  
parameter BR   = 6'b000110;// unconditional branch  
parameter ADDI = 6'b000100;// addition of immediate data to reg  
parameter BEQ  = 6'b100110;// Branch if the values are equal  
parameter NOPE = 6'b111111;// special instruction which do no operation
parameter SUBI = 6'b010100;
parameter CALL = 6'b000011;    
  
assign opcode_out_68      =  rst_68 ? 0 : opcode_68;  
assign src_reg_68_out     =  rst_68 ? 0 : src_reg_68;  
assign dest_reg_out_68    =  rst_68 ? 0 : dest_reg_68;  
assign targ_reg_out_68    =  rst_68 ? 0 : targ_reg_68;  
assign alu_src_68         =  rst_68 ? 0 : b_68;  
  
  always @ (*)  
  begin  
    #0;  
    if(rst_68)  
    begin  
     alu_out_68 = 0;  
    end  
    else  
    begin  
      case(opcode_68)  
        ADD : alu_out_68 = a_68 + b_68;  
        LDW : alu_out_68 = a_68 + sign_ext_68;   
        MUL : alu_out_68 = a_68 * b_68;  
        STW : alu_out_68 = a_68 + sign_ext_68;  
        ADDI: alu_out_68 = a_68 + sign_ext_68;  
        SUBI: alu_out_68 = a_68 - sign_ext_68;  
        CALL: alu_out_68 = b_68; 
      endcase  
    end  
  end  
endmodule  
 
 
// 4th Stage of Pipeline: // ************* Memory write ************* // 
  
module memory_write(clk_68,rst_68,opcode_68,src_reg_68,dest_reg_68,targ_reg_68,alu_out_68,alu_src_68,mem_out1_68, mem_out2_68,opcode_out_68,src_reg_out_68,dest_reg_out_68,targ_reg_out_68,mwr_d_68,mwd_d_68,mwa_d_68,mra_d_68, mrd_d_68,r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21,r22,r23,r24,r25,r26,r27,r28,r29,r30,r31);  
  
input clk_68,rst_68;  
input [5:0] opcode_68;  
input [5:0] src_reg_68,dest_reg_68,targ_reg_68;  
input [31:0] alu_out_68,alu_src_68;  
input [31:0] mrd_d_68;  
  
output reg [31:0]mem_out1_68;  
output [31:0] mem_out2_68;  
output [5:0] opcode_out_68;  
output [5:0] src_reg_out_68,dest_reg_out_68,targ_reg_out_68;  
output reg [31:0] mra_d_68;  
output reg [31:0] mwd_d_68,mwa_d_68;  
output reg mwr_d_68;  
// Each regs are intiated  
input [31:0] r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;  
// Each regs are intiated  
input [31:0] r10,r11,r12,r13,r14,r15,r16,r17,r18,r19;  
// Each regs are intiated  
input [31:0] r20,r21,r22,r23,r24,r25,r26,r27,r28,r29;  
input [31:0] r30,r31;

parameter LDW  = 6'b010111;// load data from memory to reg  
parameter STW  = 6'b010101;// stores data from reg to mem  
  
assign opcode_out_68   =  rst_68 ? 5'b0 : opcode_68;  
assign src_reg_out_68  =  rst_68 ? 5'b0 : src_reg_68;  
assign dest_reg_out_68 =  rst_68 ? 5'b0 : dest_reg_68;  
assign targ_reg_out_68 =  rst_68 ? 5'b0 : targ_reg_68;  
assign mem_out2_68     =  rst_68 ? 5'b0 : alu_src_68;  
 
  always @(*)  
  begin  
  if(rst_68)  
  begin  
    mem_out1_68 = 0;  
  end  
  else  
  begin  
    mwr_d_68 = 1'b0;  
    case(opcode_68)  
      LDW:   
      begin  
        mra_d_68 = alu_out_68;  	
        mem_out1_68 = mrd_d_68;  
      end  
      STW:  
      begin  
        mwd_d_68 = alu_src_68;  
        mwa_d_68 = alu_out_68;  
        mwr_d_68 = 1'b1;  
      end  
      default : mem_out1_68 = alu_out_68;  
    endcase  
  end  
  end  
endmodule  
 
// 5th Stage of Pipeline: // ************* Write Back Stage*************  
  
module rw(clk_68,rst_68,opcode_68,src_reg_68,dest_reg_68,targ_reg_68,mem_out1_68,mem_out2_68,r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19, r20,r21,r22,r23,r24,r25,r26,r27,r28,r29,r30,r31);  
  
input clk_68,rst_68;  
input [5:0] opcode_68;  
input [5:0] src_reg_68,dest_reg_68,targ_reg_68;  
input [31:0] mem_out1_68,mem_out2_68;  
// initiating 32 bit regs  
output reg [31:0] r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;  
output reg [31:0] r10,r11,r12,r13,r14,r15,r16,r17,r18,r19;  
output reg [31:0] r20,r21,r22,r23,r24,r25,r26,r27,r28,r29;  
output reg [31:0] r30,r31;

parameter R0 =  5'b00000;  
parameter R1 =  5'b00001;  
parameter R2 =  5'b00010;  
parameter R3 =  5'b00011;  
parameter R4 =  5'b00100;  
parameter R5 =  5'b00101;  
parameter R6 =  5'b00110;  
parameter R7 =  5'b00111;  
parameter R8 =  5'b01000;  
parameter R9 =  5'b01001;  
parameter R10 = 5'b01010;  
parameter R11 = 5'b01011;  
parameter R12 = 5'b01100;  
parameter R13 = 5'b01101;  
parameter R14 = 5'b01110;  
parameter R15 = 5'b01111;  
parameter R16 = 5'b10000;  
parameter R17 = 5'b10001;  
parameter R18 = 5'b10010;  
parameter R19 = 5'b10011;  
parameter R20 = 5'b10100;  
parameter R21 = 5'b10101;  
parameter R22 = 5'b10110;  
parameter R23 = 5'b10111;  
parameter R24 = 5'b11000;  
parameter R25 = 5'b11001;  
parameter R26 = 5'b11010;  
parameter R27 = 5'b11011;  
parameter R28 = 5'b11100;  
parameter R29 = 5'b11101;  
parameter R30 = 5'b11110;  
parameter R31 = 5'b11111;

parameter ADD  = 6'b110001;// for adding two regs and stores value reg  
parameter LDW  = 6'b010111;// load data from memory to reg  
parameter MUL  = 6'b100111;// multiply two regs  
parameter BLT  = 6'b010110;// it will branch if less than other one  
parameter STW  = 6'b010101;// stores data from reg to mem  
parameter BR   = 6'b000110;// unconditional branch  
parameter ADDI = 6'b000100;// addition of immediate data to reg  
parameter BEQ  = 6'b100110;// Branch if the values are equal  
parameter NOPE = 6'b111111;// special instruction which do no operation
parameter SUBI = 6'b010100;
parameter CALL = 6'b000011; 
  
initial   
begin  
  r0 = 0;  
  r1 = 0;  
  r2 = 0;  
  r3 = 0;  
  r4 = 3;  
  r5 = 0;  
  r6 = 0;  
  r7 = 0;  
  r8 = 0;  
  r9 = 0;  
  r10 = 0;  
  r11 = 0;  
  r12 = 0;  
  r13 = 0;  
  r14 = 0;  
  r15 = 0;  
  r16 = 0;  
  r17 = 0;  
  r18 = 0;  
  r19 = 0;  
  r20 = 0;  
  r21 = 0;  
  r22 = 0;  
  r23 = 0;  
  r24 = 0;  
  r25 = 0;  
  r26 = 0;  
  r27 = 0;  
  r28 = 0;  
  r29 = 32'h00000051;  
  r30 = 150;  
  r31 = 190;  
end  
  always @(*)  
  begin  
    case(opcode_68)  
      ADD:  
      begin  
        case(targ_reg_68)  
          R0 : r0 = mem_out1_68;  
          R1 : r1 = mem_out1_68;  
          R2 : r2 = mem_out1_68;  
          R3 : r3 = mem_out1_68;  
          R4 : r4 = mem_out1_68;  
          R5 : r5 = mem_out1_68;  
          R6 : r6 = mem_out1_68;  
          R7 : r7 = mem_out1_68;  
          R8 : r8 = mem_out1_68;  
          R9 : r9 = mem_out1_68;  
          R10 : r10 = mem_out1_68;  
          R11 : r11 = mem_out1_68;  
          R12 : r12 = mem_out1_68;  
          R13 : r13 = mem_out1_68;  
          R14 : r14 = mem_out1_68;  
          R15 : r15 = mem_out1_68;  
          R16 : r16 = mem_out1_68;  
          R17 : r17 = mem_out1_68;  
          R18 : r18 = mem_out1_68;  
          R19 : r19 = mem_out1_68;  
          R20 : r20 = mem_out1_68;  
          R21 : r21 = mem_out1_68;  
          R22 : r22 = mem_out1_68;  
          R23 : r23 = mem_out1_68;  
          R24 : r24 = mem_out1_68;  
          R25 : r25 = mem_out1_68;  
          R26 : r26 = mem_out1_68;  
          R27 : r27 = mem_out1_68;  
          R28 : r28 = mem_out1_68;  
          R29 : r29 = mem_out1_68;  
          R30 : r30 = mem_out1_68;  
          R31 : r31 = mem_out1_68;  
        endcase  
      end  
      LDW:  
      begin  
        case(dest_reg_68)  
          R0 : r0 = mem_out1_68;  
          R1 : r1 = mem_out1_68;  
          R2 : r2 = mem_out1_68;  
          R3 : r3 = mem_out1_68;  
          R4 : r4 = mem_out1_68;  
          R5 : r5 = mem_out1_68;  
          R6 : r6 = mem_out1_68;  
          R7 : r7 = mem_out1_68;  
          R8 : r8 = mem_out1_68;  
          R9 : r9 = mem_out1_68;  
          R10 : r10 = mem_out1_68;  
          R11 : r11 = mem_out1_68;  
          R12 : r12 = mem_out1_68;  
          R13 : r13 = mem_out1_68;  
          R14 : r14 = mem_out1_68;  
          R15 : r15 = mem_out1_68;  
          R16 : r16 = mem_out1_68;  
          R17 : r17 = mem_out1_68;  
          R18 : r18 = mem_out1_68;  
          R19 : r19 = mem_out1_68;  
          R20 : r20 = mem_out1_68;  
          R21 : r21 = mem_out1_68;  
          R22 : r22 = mem_out1_68;  
          R23 : r23 = mem_out1_68;  
          R24 : r24 = mem_out1_68;  
          R25 : r25 = mem_out1_68;  
          R26 : r26 = mem_out1_68;  
          R27 : r27 = mem_out1_68;  
          R28 : r28 = mem_out1_68;  
          R29 : r29 = mem_out1_68;  
          R30 : r30 = mem_out1_68;  
          R31 : r31 = mem_out1_68;  
        endcase  
      end  
      MUL:  
      begin  
        case(targ_reg_68)  
          R0 : r0 = mem_out1_68;  
          R1 : r1 = mem_out1_68;  
          R2 : r2 = mem_out1_68;  
          R3 : r3 = mem_out1_68;  
          R4 : r4 = mem_out1_68;  
          R5 : r5 = mem_out1_68;  
          R6 : r6 = mem_out1_68;  
          R7 : r7 = mem_out1_68;  
          R8 : r8 = mem_out1_68;  
          R9 : r9 = mem_out1_68;  
          R10 : r10 = mem_out1_68;  
          R11 : r11 = mem_out1_68;  
          R12 : r12 = mem_out1_68;  
          R13 : r13 = mem_out1_68;  
          R14 : r14 = mem_out1_68;  
          R15 : r15 = mem_out1_68;  
          R16 : r16 = mem_out1_68;  
          R17 : r17 = mem_out1_68;  
          R18 : r18 = mem_out1_68;  
          R19 : r19 = mem_out1_68;  
          R20 : r20 = mem_out1_68;  
          R21 : r21 = mem_out1_68;  
          R22 : r22 = mem_out1_68;  
          R23 : r23 = mem_out1_68;  
          R24 : r24 = mem_out1_68;  
          R25 : r25 = mem_out1_68;  
          R26 : r26 = mem_out1_68;  
          R27 : r27 = mem_out1_68;  
          R28 : r28 = mem_out1_68;  
          R29 : r29 = mem_out1_68;  
          R30 : r30 = mem_out1_68;  
          R31 : r31 = mem_out1_68;  
        endcase  
      end  
      ADDI:  
      begin  
        case(dest_reg_68)  
          R0 : r0 = mem_out1_68;  
          R1 : r1 = mem_out1_68;  
          R2 : r2 = mem_out1_68;  
          R3 : r3 = mem_out1_68;  
          R4 : r4 = mem_out1_68;  
          R5 : r5 = mem_out1_68;  
          R6 : r6 = mem_out1_68;  
          R7 : r7 = mem_out1_68;  
          R8 : r8 = mem_out1_68;  
          R9 : r9 = mem_out1_68;  
          R10 : r10 = mem_out1_68;  
          R11 : r11 = mem_out1_68;  
          R12 : r12 = mem_out1_68;  
          R13 : r13 = mem_out1_68;  
          R14 : r14 = mem_out1_68;  
          R15 : r15 = mem_out1_68;  
          R16 : r16 = mem_out1_68;  
          R17 : r17 = mem_out1_68;  
          R18 : r18 = mem_out1_68;  
          R19 : r19 = mem_out1_68;  
          R20 : r20 = mem_out1_68;  
          R21 : r21 = mem_out1_68;  
          R22 : r22 = mem_out1_68;  
          R23 : r23 = mem_out1_68;  
          R24 : r24 = mem_out1_68;  
          R25 : r25 = mem_out1_68;  
          R26 : r26 = mem_out1_68;  
          R27 : r27 = mem_out1_68;  
          R28 : r28 = mem_out1_68;  
          R29 : r29 = mem_out1_68;  
          R30 : r30 = mem_out1_68;  
          R31 : r31 = mem_out1_68;  
        endcase  
      end  
      CALL :  
      begin  
        r31 = mem_out2_68;  
      end  
      SUBI:  
      begin  
        case(dest_reg_68)  
          R0 : r0 = mem_out1_68;  
          R1 : r1 = mem_out1_68;  
          R2 : r2 = mem_out1_68;  
          R3 : r3 = mem_out1_68;  
          R4 : r4 = mem_out1_68;  
          R5 : r5 = mem_out1_68;  
          R6 : r6 = mem_out1_68;  
          R7 : r7 = mem_out1_68;  
          R8 : r8 = mem_out1_68;  
          R9 : r9 = mem_out1_68;  
          R10 : r10 = mem_out1_68;  
          R11 : r11 = mem_out1_68;  
          R12 : r12 = mem_out1_68;  
          R13 : r13 = mem_out1_68;  
          R14 : r14 = mem_out1_68;  
          R15 : r15 = mem_out1_68;  
          R16 : r16 = mem_out1_68;  
          R17 : r17 = mem_out1_68;  
          R18 : r18 = mem_out1_68;  
          R19 : r19 = mem_out1_68;  
          R20 : r20 = mem_out1_68;  
          R21 : r21 = mem_out1_68;  
          R22 : r22 = mem_out1_68;  
          R23 : r23 = mem_out1_68;  
          R24 : r24 = mem_out1_68;  
          R25 : r25 = mem_out1_68;  
          R26 : r26 = mem_out1_68;  
          R27 : r27 = mem_out1_68;  
          R28 : r28 = mem_out1_68;  
          R29 : r29 = mem_out1_68;  
          R30 : r30 = mem_out1_68;  
          R31 : r31 = mem_out1_68;  
        endcase  
      end  
    endcase  
  end  
endmodule  
 
