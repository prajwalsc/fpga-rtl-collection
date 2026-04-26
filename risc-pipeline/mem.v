//Data memory  
  
module data_mem_68(input clk_68,input [31:0] waddr_68, input [31:0] wdata_68, input write_68, input [31:0] raddr_68, output [31:0] rdata_68);  
  
reg [31:0] mem_68[0:2000];  
reg [31:0] rdata_68x;  
 
initial  
begin  
 
// Writing SJSU ID in the mem_68ory locations:  
// SJSU ID: 017900168 
// For 9 Digits 9 Location will be required   
    mem_68[26] = 32'h00000000;    // Digit: 0(Decimal) = = = 0(Hex)   
    mem_68[30] = 32'h00000001;    // Digit: 1(Decimal) = = = 1(Hex)    
    mem_68[34] = 32'h00000007;    // Digit: 1(Decimal) = = = 1(Hex)  
    mem_68[38] = 32'h00000009;    // Digit: 4(Decimal) = = = 4(Hex)  
    mem_68[42] = 32'h00000000;    // Digit: 8(Decimal) = = = 8(Hex)  
    mem_68[46] = 32'h00000000;    // Digit: 7(Decimal) = = = 7(Hex)  
    mem_68[50] = 32'h00000001;    // Digit: 8(Decimal) = = = 8(Hex)  
    mem_68[54] = 32'h00000006;    // Digit: 4(Decimal) = = = 4(Hex)  
    mem_68[58] = 32'h00000008;    // Digit: 0(Decimal) = = = 0(Hex)  
      
// Writing Unit Vector    
  
// For 9 Digits 9 Location will be required   
    mem_68[60] = 32'h00000001; // Digit: 0(Decimal)  = = =  0(Hex)  
    mem_68[64] = 32'h00000001; // Digit: 2(Decimal)  = = =  2(Hex)  
    mem_68[68] = 32'h00000001; // Digit: 2(Decimal)  = = =  2(Hex)  
    mem_68[72] = 32'h00000001; // Digit: 8(Decimal)  = = =  8(Hex)  
    mem_68[76] = 32'h00000001; // Digit: 16(Decimal) = = =  10(Hex)  
    mem_68[80] = 32'h00000001; // Digit: 14(Decimal) = = =  E(Hex)  
    mem_68[84] = 32'h00000001; // Digit: 16(Decimal) = = =  10(Hex)  
    mem_68[88] = 32'h00000001; // Digit: 8(Decimal)  = = =  8(Hex)  
    mem_68[92] = 32'h00000001; // Digit: 0(Decimal)  = = =  0(Hex)  
end   
always @(*) begin  
  rdata_68x =  mem_68[raddr_68];  
end   
//  $monitor (" mem_68 ----->>>> %d  at time %t",mem_68[7],$realtime);   
endmodule  
  
  
//Instruction memory  
// Making instruction memory, where instruction will be store.  
 
module ins_mem_68(input clk_68,input [31:0] waddr_68, input [31:0] wdata_68, input write_68, input [31:0] raddr_68, output [31:0] rdata_68);  
reg [31:0] mem_68[0:2000];  
reg [31:0] rdatax_68;
initial   
begin    
        mem_68[0]  = 32'h00000825; // addu $r1, $r0, $r0 (result = 0) [R-type: 000000|00000|00000|00001|00000|100101]
        mem_68[4]  = 32'h10E00007; // be -loop: beq $r7, $r0, done [I-type: 000100|00111|00000|00000111] (offset 7 to done)
        mem_68[8]  = 32'h88620000; // ldw $r2, 0($r3) [100010|00011|00010|0000000000000000]
        mem_68[12] = 32'h88A40000; // ldw $r4, 0($r5) [100010|00101|00100|0000000000000000]
        mem_68[16] = 32'h00441018; // mul $r2, $r2, $r4 [R-type: 000000|00010|00100|00010|00000|011000]
        mem_68[20] = 32'h00220825; // addu $r1, $r1, $r2 [R-type: 000000|00001|00010|00001|00000|100101]
        mem_68[24] = 32'h24630004; // addiu $r3, $r3, 4 [I-type: 001001|00011|00011|0000000000000100]
        mem_68[28] = 32'h24A50004; // addiu $r5, $r5, 4 [I-type: 001001|00101|00101|0000000000000100]
        mem_68[32] = 32'h24E70001; // addiu $r7, $r7, 1 [I-type: 001001|00111|00111|0000000000000001]
        mem_68[36] = 32'h08000002; // j loop [J-type: 000010|000000000000000000000010] (jump to mem_68[8])
        mem_68[40] = 32'h03E00008; // -done: jr $r31 [R-type: 000000|11111|00000|00000|00000|001000]  
end  
assign rdata_68 = rdatax_68;  
always @(*) begin  
rdatax_68 <=  mem_68[raddr_68];  
end   
endmodule 
