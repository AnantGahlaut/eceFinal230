//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    reg [5:0] state_reg;
 
    wire [5:0] count_next;
    assign count_next = (state_reg == 6'd0) ? 6'd0 : (state_reg - 6'd1);
 
    always @(posedge clk or posedge rst) begin
        if (rst)
            state_reg <= 6'd0;                          
        else if (load)
            state_reg <= load_value;                    
        else
            state_reg <= en ? count_next : state_reg;   
    end
 
    assign state = state_reg;

endmodule