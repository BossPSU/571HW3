import fp_pkg::*;

module fp_sorter(
	input float a,
	input float b,
	output float bign,
	output float smalln
);

	always_comb begin
		if ({a.exp, a.frac} >= {b.exp,b.frac}) begin
			bign = a;
			smalln = b;
		end else begin
			bign = b;
			smalln = a;
		end
	end
endmodule
