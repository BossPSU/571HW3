import fp_pkg::*;

module fp_sum_significands_tb;

float bign,smalln;
logic [FRACTION_BITS:0] sum;

fp_sum_significands dut(.*);

task automatic run_test(
	input bit sign_big, sign_small,
	input bit [EXPONENT_BITS-1:0] exp,
	input bit [FRACTION_BITS-1:0] frac_big, frac_small
);
	logic [FRACTION_BITS:0] sig_big, sig_small, ref_sum;
	begin
		bign = fpnumberfromcomponents(sign_big,exp, frac_big);
		smalln = fpnumberfromcomponents(sign_small, exp, frac_small);
		sig_big   = {1'b1, frac_big};
      		sig_small = {1'b1, frac_small};

      		if (sig_big == sig_small) begin
        		ref_sum = sig_big + sig_small;
      		end else begin
			ref_sum = sig_big - sig_small;
      		end
      		#1ns
      		if(sum!=ref_sum)begin
      			$display("SUM: expected 0x%0h, actual 0x%0h",ref_sum,sum);
      		end else begin
      			$display("PASS");
      		end
      	end
endtask

initial begin
	bit [EXPONENT_BITS-1:0] exp_mid;
    	exp_mid = 8'd127;
    	
    	run_test(1'b0, 1'b0, exp_mid, 'h000000, 'h400000);
    	run_test(1'b1, 1'b1, exp_mid, 'h200000, 'h600000);
    	run_test(1'b1, 1'b1, exp_mid, 'h700000, 'h200000);
    	run_test(1'b1, 1'b0, exp_mid, 'h700000, 'h200000);
    	run_test(1'b0, 1'b0, exp_mid, 'h400000, 'h400000);
    	run_test(1'b1, 1'b1, exp_mid, 'h400000, 'h400000);
    	
	repeat (20) begin
      		bit sign_big;
      		bit sign_small;
      		bit [FRACTION_BITS-1:0] frac_big;
      		bit [FRACTION_BITS-1:0] frac_small;
      		bit [FRACTION_BITS-1:0] tmp_frac;

      		sign_big    = $urandom_range(0,1);
      		sign_small  = $urandom_range(0,1);
      		frac_big    = $urandom();
      		frac_small  = $urandom();

      		if ({1'b1, frac_big} < {1'b1, frac_small}) begin
        		tmp_frac   = frac_big;
        		frac_big   = frac_small;
        		frac_small = tmp_frac;
      		end
      		run_test(sign_big, sign_small, exp_mid, frac_big, frac_small);
      	end
end
endmodule
    	
    	
    	
    	
    	
