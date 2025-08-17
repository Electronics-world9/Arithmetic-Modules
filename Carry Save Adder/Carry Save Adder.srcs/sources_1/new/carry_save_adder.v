`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2025 08:31:50 AM
// Design Name: 
// Module Name: carry_save_adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module carry_save_adder(
    input [3:0] A,
    input [3:0] B,
    input [3:0] C,
    output [4:0] Sum,
    output Cout,
    output [5:0] OUT
    );
    wire [3:0]sum_temp , cout_temp,co;
    full_adder fa1(A[0],B[0],C[0],sum_temp[0],cout_temp[0]);
    full_adder fa2(A[1],B[1],C[1],sum_temp[1],cout_temp[1]);
    full_adder fa3(A[2],B[2],C[2],sum_temp[2],cout_temp[2]);
    full_adder fa4(A[3],B[3],C[3],sum_temp[3],cout_temp[3]);
    full_adder fa5(sum_temp[1],cout_temp[0],1'b0,Sum[1],co[0]);
    full_adder fa6(sum_temp[2],cout_temp[1],co[0],Sum[2],co[1]);
    full_adder fa7(sum_temp[3],cout_temp[2],co[1],Sum[3],co[2]);
    full_adder fa8(1'b0,cout_temp[3],co[2],Sum[4],Cout);
    
    assign Sum[0]=sum_temp[0];
    assign OUT ={Sum,Cout};
    
endmodule
