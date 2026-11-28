module alumux(
    inout[31:0] writedata,immext,
    input alusrc,
    output[31:0] srcB

    );
    assign srcB=alusrc?immext:writedata;
endmodule
