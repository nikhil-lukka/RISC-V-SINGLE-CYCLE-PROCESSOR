module datamem_mux(
    input [31:0] aluresult,readdata,
    input resultsrc,
    output [31:0] result

    );
    assign result=resultsrc?readdata:aluresult;
    
endmodule
