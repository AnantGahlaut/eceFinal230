//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

    reg [5:0] state_reg;
 
    wire [5:0] next_state;
    assign next_state = (state_reg == 6'd59) ? 6'd0 : (state_reg + 6'd1);
 
    always @(posedge clk or posedge rst) begin
        if (rst)
            state_reg <= 6'd0;                        
        else
            state_reg <= en ? next_state : state_reg;
    end
 
    assign state = state_reg;
   
endmodule




