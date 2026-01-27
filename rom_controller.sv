`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Amer Salem
// 
// Create Date: 01/22/2026 03:50:26 PM
// Design Name: 
// Module Name: rom_controller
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


module rom_controller(
    input  logic [7:0] addr,
    input  logic        enable,
    input  logic        clk,
    output logic [7:0]  data_out
);

  rom sys_rom (
    .clk      (clk),
    .enable   (enable),
    .addr     (addr),
    .data_out (data_out)
  );

endmodule

