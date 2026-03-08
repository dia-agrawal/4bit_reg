`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/08/2026 12:21:45 PM
// Design Name: 
// Module Name: basic_cell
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


module basic_cell(
    output reg Q,
    input CLR, CLK, //clr = active low
    input [1:0] Sel,
    input [3:0] I
    );
    
    wire data; 
    
    always @ (posedge CLK or negedge CLR)
    if (!CLR)
    Q <= 0; 
    else 
    Q <= data; 
    
    assign data = I[Sel]; 
endmodule
