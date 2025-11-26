import fp_pkg::*;

module fp_alignment_tb;

float bign,smalln,aligned;

fp_alignment dut (.*);

task automatic run_test(input shortreal sa, input shortreal sb);
	shortreal big_sr, small_sr, out_sr;
	float fbign_local, fsmalln_local;
	
	begin
		 if (sr_abs(sa) >= sr_abs(sb)) begin
        		big_sr   = sa;
        		small_sr = sb;
      		end else begin
        		big_sr   = sb;
        		small_sr = sa;
      		end
      		
      		bign   = fpnumberfromshortreal(big_sr);
      		smalln = fpnumberfromshortreal(small_sr);
      		fbign_local   = bign;
      		fsmalln_local = smalln;
      		#1ns;
      		out_sr = shortrealfromfpnumber(aligned);
      		
      		if ((aligned.exp != fbign_local.exp) || (aligned.sign != fsmalln_local.sign)) begin
      			$display("EXP:expected = 0x%0h actual = 0x%0h , SIGN:expected = %0b actual = %0b", aligned.exp, fbign_local.exp, aligned.sign, fsmalln_local.sign);
      		end else begin
      			$display("PASS");
      		end
      	end
endtask

initial begin
	run_test(2.0,      1.0);       // same sign, different exponents
    	run_test(8.0,      0.5);       // large exponent gap
    	run_test(-4.0,     1.0);       // different signs
    	run_test(-3.5,    -0.25);      // both negative
   	run_test(0.0,      5.0);       // zero vs non-zero
    	run_test(-0.0,     1.0);       // signed zero
    	run_test(1.0,      1.0);       // equal values

    	// Random tests
    	repeat (20) begin
      	shortreal ra, rb;
      	ra = ($urandom_range(-1000, 1000)) / 100.0;
      	rb = ($urandom_range(-1000, 1000)) / 100.0;
      	run_test(ra, rb);
	end
end
endmodule
