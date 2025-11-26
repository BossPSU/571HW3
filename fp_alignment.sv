import fp_pkg::*;

module fp_alignment(
	input float bign,
	input float smalln,
	output float aligned
);

	localparam int SIG_BITS = FRACTION_BITS + 1;
	logic [SIG_BITS-1:0] sig_small;
	logic [SIG_BITS-1:0] sig_small_shifted;
	int exp_diff;
	
	always_comb begin
		aligned = smalln;
		exp_diff = bign.exp - smalln.exp;
		sig_small = {1'b1, smalln.frac};
		
		if (exp_diff >= SIG_BITS) begin
			sig_small_shifted = '0;
		end else if (exp_diff >0) begin
			sig_small_shifted = sig_small >> exp_diff;
		end else begin
			sig_small_shifted = sig_small;
		end
		
		aligned.sign = smalln.sign;
		aligned.exp = bign.exp;
		aligned.frac = sig_small_shifted[FRACTION_BITS-1:0];
	end
endmodule
		
