module apb4_protocol_checker (
    input logic        PCLK,
    input logic        PRESETn,
    input logic        PSEL,
    input logic        PENABLE,
    input logic        PREADY,
    input logic        PWRITE,
    input logic [31:0] PADDR,
    input logic [31:0] PWDATA
);
  default clocking cb @(posedge PCLK); endclocking
  default disable iff (!PRESETn);

  penable_requires_psel:
    assert property (PENABLE |-> PSEL)
      else $error("APB4 violation: PENABLE requires PSEL");

  setup_advances_to_access:
    assert property (PSEL && !PENABLE |=> PSEL && PENABLE)
      else $error("APB4 violation: setup phase did not advance to access phase");

  control_stable_while_waiting:
    assert property (PSEL && PENABLE && !PREADY |=> $stable({PADDR, PWRITE, PWDATA}))
      else $error("APB4 violation: control changed while waiting for PREADY");

  control_known_when_selected:
    assert property (PSEL |-> !$isunknown({PENABLE, PWRITE, PADDR}))
      else $error("APB4 violation: unknown control value while PSEL is active");
endmodule

