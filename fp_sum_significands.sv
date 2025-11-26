import fp_pkg::*;

module fp_sum_significands (
	input float bign,
	input float smalln,
	output logic [FRACTION_BITS:0] sum
);

	localparam int SIG_BITS = FRACTION_BITS + 1;
	logic [SIG_BITS-1:0] sig_big;
	logic [SIG_BITS-1:0] sig_small;
	
	always_comb begin
		sig_big = {1'b1, bign.frac};
		sig_small = {1'b1, smalln.frac};
		
		if (bign.sign == smalln.sign) begin
			sum = sig_big + sig_small;
		end else begin
			sum = sig_big - sig_small;
		end
	end
endmodule
