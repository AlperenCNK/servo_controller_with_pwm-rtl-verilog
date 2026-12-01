module pwm_counter(
input wire clk,
input wire reset,
input wire [16:0] pulse_limit,
output wire pwm_out
);


reg [19:0] counter;

wire reset_counter = counter >= 999_999;
assign pwm_out = (~reset)&&(counter < pulse_limit);

always@(posedge clk or posedge reset)begin

	if(reset)begin
		counter <= 0;
	end else begin
		if(reset_counter)begin
			counter <= 0;
		end else begin
			counter <= counter + 1;
		end
	end
end

endmodule