//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] Current; //current state
    wire [5:0] Next; //next state
    wire [5:0] dec; //contains decrement logic
    
    //Assign to current state
    
    assign state[5:0] = Current[5:0];
    
    //Down counter decrement logic
    assign dec[0] = ~Current[0];
    assign dec[1] = Current[1] ^ ~Current[0];
    assign dec[2] = Current[2] ^ (~Current[1] & ~Current[0]);
    assign dec[3] = Current[3] ^ (~Current[2] & ~Current[1] & ~Current[0]);
    assign dec[4] = Current[4] ^ (~Current[3] & ~Current[2] & ~Current[1] & ~Current[0]);
    assign dec[5] = Current[5] ^ (~Current[4] & ~Current[3] & ~Current[2] & ~Current[1] & ~Current[0]);

    //If load is active, load the initial values in
    //If enable is on and counter isn't at 0, decrement using dec
    assign Next = load   ? load_value :
                     en     ? (Current == 6'b000000 ? 6'b000000 : dec) :
                     Current;

    // dff-s
    dff dff_Zero(
    .d(Next[0]),
    .q(Current[0]),
    .clk(clk),
    .rst(rst)
    );
    
    dff dff_One(
    .d(Next[1]),
    .q(Current[1]),
    .clk(clk),
    .rst(rst)
    );
    
    dff dff_Two(
    .d(Next[2]),
    .q(Current[2]),
    .clk(clk),
    .rst(rst)
    );
    
    dff dff_Three(
    .d(Next[3]),
    .q(Current[3]),
    .clk(clk),
    .rst(rst)
    );
    
    dff dff_Four(
    .d(Next[4]),
    .q(Current[4]),
    .clk(clk),
    .rst(rst)
    );
    
    dff dff_Five(
    .d(Next[5]),
    .q(Current[5]),
    .clk(clk),
    .rst(rst)
    );

endmodule