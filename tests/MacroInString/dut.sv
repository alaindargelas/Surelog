// A macro is not substituted inside a string literal, in the source or in
// a macro body; a string a macro body builds with `" expands its embedded
// macros and its arguments (IEEE 1800-2023 22.5.1, Surelog #5081).
`define HI Hello
`define LO "`HI, world"
`define H(x) "Hello, x"
`define Q(x) `"x `HI`"
`define E(x) `"a `\`"x`\`" b`"
module top;
  initial begin
    $display("`HI, world");
    $display(`LO);
    $display(`H(world));
    $display(`Q(there));
    $display(`E(q));
  end
endmodule
