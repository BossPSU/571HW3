import fp_pkg::*;

module fp_sorter_tb;

	float a,b,bign,smalln;
	fp_sorter dut(.*);
	
	task automatic run_test (shortreal sa, shortreal sb);
		shortreal ref_bign, ref_smalln, out_bign, out_smalln;
		begin
			a = fpnumberfromshortreal(sa);
			b = fpnumberfromshortreal(sb);
			#1ns;
			out_bign = shortrealfromfpnumber(bign);
			out_smalln = shortrealfromfpnumber(smalln); 
			if (sr_abs(sa) >= sr_abs(sb)) begin //sr_abs function from fp_pkg
				ref_bign = sa;
				ref_smalln = sb;
			end else begin
				ref_bign = sb;
				ref_smalln = sa;
			end
			
			if ((ref_bign != out_bign) || (ref_smalln != out_smalln)) begin
				$display("bign: expected=%f, actual=%f  smalln: expected=%f, actual=%f", ref_bign, out_bign, ref_smalln, out_smalln);
			end else begin
				$display("PASS");
			end
		end
	endtask
	
	initial begin
		run_test(1.0,       2.0);      // simple positive compare
    		run_test(-3.5,      1.25);     // negative vs positive
    		run_test(-4.0,     -1.0);      // both negative
    		run_test(0.0,       5.0);      // zero vs positive
    		run_test(-0.0,      0.0);      // +0 vs -0
    		run_test(-2.5,     -2.5);      // equal magnitude & value
    		run_test(-2.5,      2.5);      // equal magnitude, different sign
    		
    		repeat (20) begin
    			shortreal ra, rb;
    			ra = ($urandom_range(-10,10));
    			rb = ($urandom_range(-10,10));
    			run_test(ra,rb);
    		end
    	end
endmodule
			
