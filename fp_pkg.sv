package fp_pkg;

localparam int EXPONENT_BITS = 8;
localparam int FRACTION_BITS = 23;
localparam int FLOAT_BITS = 1 + EXPONENT_BITS + FRACTION_BITS;

typedef struct packed {
	bit sign;
	bit [EXPONENT_BITS-1:0] exp;
	bit [FRACTION_BITS-1:0] frac;
} float;

typedef union packed {
	float f;
	bit [FLOAT_BITS-1:0] bits;
} float_u;

function float fpnumberfromcomponents (
	input bit sign,
	input bit [EXPONENT_BITS-1:0] exp,
	input bit [FRACTION_BITS-1:0] frac
);
	float tmp;
	begin
		tmp.sign = sign;
		tmp.exp = exp;
		tmp.frac = frac;
		fpnumberfromcomponents = tmp;
	end
endfunction

function float fpnumberfromshortreal (input shortreal sr);
	float_u u;
	int unsigned bits;
	begin
		bits = $shortrealtobits(sr);
		u.bits = bits[FLOAT_BITS-1:0];
		fpnumberfromshortreal = u.f;
	end
endfunction

function shortreal shortrealfromfpnumber (input float f);
	float_u u;
	begin
		u.f = f;
		shortrealfromfpnumber = $bitstoshortreal(u.bits);
	end
endfunction

function void printfp (input float f);
	begin
	$display("FP: sign=%0b exp=0x%0h frac = 0x%0h", f.sign, f.exp, f.frac);
	end
endfunction

function automatic shortreal sr_abs(shortreal x);
		if (x<0) begin
			sr_abs = -x;
		end else begin
			sr_abs = x;
		end
endfunction
endpackage : fp_pkg
	
	
	
