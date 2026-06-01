`timescale 1ns/1ps
module apb4_checker_tb;
  logic        PCLK = 1'b0;
  logic        PRESETn;
  logic        PSEL;
  logic        PENABLE;
  logic        PREADY;
  logic        PWRITE;
  logic [31:0] PADDR;
  logic [31:0] PWDATA;

  always #5ns PCLK = ~PCLK;

  apb4_protocol_checker protocol_checker (.*);

  task automatic legal_transfer(input logic write, input logic [31:0] addr, input logic [31:0] data);
    @(negedge PCLK);
    PSEL    = 1'b1;
    PENABLE = 1'b0;
    PWRITE  = write;
    PADDR   = addr;
    PWDATA  = data;
    @(negedge PCLK);
    PENABLE = 1'b1;
    @(negedge PCLK);
    PSEL    = 1'b0;
    PENABLE = 1'b0;
  endtask

  initial begin
    PRESETn = 1'b0;
    PSEL    = 1'b0;
    PENABLE = 1'b0;
    PREADY  = 1'b1;
    PWRITE  = 1'b0;
    PADDR   = '0;
    PWDATA  = '0;
    repeat (3) @(negedge PCLK);
    PRESETn = 1'b1;

    legal_transfer(1'b1, 32'h0000_0004, 32'hcafe_babe);
    legal_transfer(1'b0, 32'h0000_0004, 32'h0000_0000);

`ifdef APB4_NEGATIVE_TEST
    @(negedge PCLK);
    PENABLE = 1'b1;
    PSEL    = 1'b0;
    @(negedge PCLK);
    $display("APB4_SVA_NEGATIVE_TEST_COMPLETED");
`else
    $display("APB4_SVA_POSITIVE_TEST_PASS");
`endif
    $finish;
  end
endmodule
