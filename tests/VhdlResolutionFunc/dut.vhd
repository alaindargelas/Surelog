-- A subtype with a resolution function: its typespec carries the function
-- (Resolution_func, #5079), the scalar one a typespec of its own, not the
-- type mark's.  The function's body may come after the subtype.
entity rs is
  port (a : in bit; y, z : out bit; v : out bit_vector(1 downto 0));
end;
architecture t of rs is
  function inv_res (v : bit_vector) return bit is
  begin
    return not v(v'low);
  end function;
  function late_res (v : bit_vector) return bit;
  subtype rbit is inv_res bit;
  subtype lbit is late_res bit;
  type rbit_vector is array (natural range <>) of rbit;
  function late_res (v : bit_vector) return bit is
  begin
    return v(v'low);
  end function;
  signal s : rbit;
  signal l : lbit;
  signal w : rbit_vector(1 downto 0);
  signal p : bit;
begin
  s <= a;
  l <= a;
  w <= (a, a);
  p <= a;
  y <= s;
  z <= l;
  v <= bit_vector(w);
end;
