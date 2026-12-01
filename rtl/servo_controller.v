module servo_controller(
input wire clk,
input wire reset,
input wire uart_rx,
output wire servo_pwm
);

wire [7:0] uart_out_data;
wire uart_ready;
reg [16:0] limit;

rx uart_rx_module(
.clk(clk),
.reset(reset),
.data_in(uart_rx),
.data_out(uart_out_data),
.ready(uart_ready)
);


pwm_counter pwm_counter_module(
.clk(clk),
.reset(reset),
.pulse_limit(limit),
.pwm_out(servo_pwm)

);

always@(posedge clk or posedge reset)begin
	if(reset)begin
		limit <= 50_000;
	end else if(uart_out_data == 49 && uart_ready == 1)begin
		limit <= 50_000;
	end else if(uart_out_data == 50 && uart_ready == 1)begin
		limit <= 75_000;
	end else if(uart_out_data == 51 && uart_ready == 1)begin
		limit <= 100_000;
	end

end



endmodule