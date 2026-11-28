module datamemory(
    input clk,
    input memwrite,
    input [31:0] aluresult,
    input [31:0] wd,
    output [31:0] rd
    );
    reg[31:0] memdata[255:0];
    integer i;
    initial begin
        for(i=0;i<255;i=i+1)begin
            memdata[i]=32'b0;
            end
        end
        
    always@(posedge clk) begin
        if(memwrite)
            memdata[aluresult[9:2]]<=wd;
            end
     assign rd=memdata[aluresult[9:2]];
  
endmodule
