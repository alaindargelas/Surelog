-- A resolution function declared without a body (NvcUnit eopt/arrayref1):
-- every signal of the subtype is resolved by it, one driver included (LRM
-- 4.6), so the design has no value; nvc: "missing body for function
-- RESOLVED".  An elaboration error (#5079).
entity arrayref is
  port (i : in integer);
end entity;
architecture test of arrayref is
  function resolved (x : bit_vector) return bit;
  subtype r_bit is resolved bit;
  signal x : r_bit;
begin
  x <= '1';
end architecture;
