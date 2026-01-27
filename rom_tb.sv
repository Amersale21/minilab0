`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/22/2026 04:50:38 PM
// Design Name: 
// Module Name: rom_tb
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


module rom_tb();

  logic clk, enable;
  logic [7:0] addr;
  logic [7:0] data_out;
  logic error = 0;

  rom_controller dut (
    .clk      (clk),
    .enable   (enable),
    .addr     (addr),
    .data_out (data_out)
  );

  initial begin
    clk = 0;

    // Cycle 1: Disable -> expect 00
    // Apply inputs on negedge
    @(negedge clk);
    enable = 0;
    addr   = 8'b0000_0001;

    @(posedge clk); #1;
    if (data_out !== 8'h00) begin
      $display("Error: enable=0, expected 00, got %h", data_out);
      error = 1;
    end

    // Cycle 2: Enable + addr mem[0] -> expect FF
    @(negedge clk);
    enable = 1;
    addr   = 8'b0000_0001; // mem[0] = FF

    @(posedge clk); #1;
    if (data_out !== 8'hFF) begin
      $display("Error: addr=0000_0001 expected FF, got %h", data_out);
      error = 1;
    end

    // Cycle 3: addr mem[3] -> expect 9D
    @(negedge clk);
    addr = 8'b0000_1000; // mem[3] = 9D

    @(posedge clk); #1;
    if (data_out !== 8'h9D) begin
      $display("Error: addr=0000_1000 expected 9D, got %h", data_out);
      error = 1;
    end

    // Cycle 4: addr mem[6] -> expect C5
    @(negedge clk);
    addr = 8'b0100_0000; // mem[6] = C5

    @(posedge clk); #1;
    if (data_out !== 8'hC5) begin
      $display("Error: addr=0100_0000 expected C5, got %h", data_out);
      error = 1;
    end

    // Cycle 5: Disable -> expect 00
    @(negedge clk);
    enable = 0;

    @(posedge clk); #1;
    if (data_out !== 8'h00) begin
      $display("Error: enable=0 expected 00, got %h", data_out);
      error = 1;
    end

    if (!error)
      $display("All tests pass YAHOO!");

    $stop;
  end

  // 10ns period clock
  always #5 clk = ~clk;

endmodule