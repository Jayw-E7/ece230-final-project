//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    
    wire [5:0] Current;
    wire [5:0] Next;
    wire [5:0] Count;
    
    wire carry_one;
    wire carry_two;
    wire carry_three;
    wire carry_four;
    wire carry_five;
    
    assign state = Current;
    
    assign Next = (Current >= 6'b111011 && en) ? 6'b000000 : Count;
    /* Assigns next vector to count if current is equal to the reset value (Binary 60) */
    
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
    
    // fa-s
   full_adder fa_Zero(
   .A(Current[0]),
   .B(en),
   .Cin(1'b0),
   .Cout(carry_one),
   .Y(Count[0])
   );
   
   full_adder fa_One(
   .A(Current[1]),
   .B(1'b0),
   .Cin(carry_one),
   .Cout(carry_two),
   .Y(Count[1])
   );
   
   full_adder fa_Two(
   .A(Current[2]),
   .B(1'b0),
   .Cin(carry_two),
   .Cout(carry_three),
   .Y(Count[2])
   );
   
   full_adder fa_Three(
   .A(Current[3]),
   .B(1'b0),
   .Cin(carry_three),
   .Cout(carry_four),
   .Y(Count[3])
   );
   
   full_adder fa_Four(
   .A(Current[4]),
   .B(1'b0),
   .Cin(carry_four),
   .Cout(carry_five),
   .Y(Count[4])
   );
   
   full_adder fa_Five(
   .A(Current[5]),
   .B(1'b0),
   .Cin(carry_five),
   .Cout(),
   .Y(Count[5])
   );
   
endmodule
