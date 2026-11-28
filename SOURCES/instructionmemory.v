module instructionmemory(
    input [31:0] pc,
    output [31:0] instr

    );
    reg [31:0] memory [255:0];
    initial begin
        $readmemh("MEMO.mem",memory);
        end
    assign instr=memory[pc>>2];
endmodule
