
module memory_system(
    input  wire [7:0] data,    
    input  wire store,   
    input  wire [1:0] addr,    
    output reg  [7:0] memory   
);

    reg store0, store1, store2, store3;
    always @(*) begin
        store0 = 1'b0;
        store1 = 1'b0;
        store2 = 1'b0;
        store3 = 1'b0;
        case (addr)
            2'b00: store0 = store;
            2'b01: store1 = store;
            2'b10: store2 = store;
            2'b11: store3 = store;
        endcase
    end

    reg [7:0] data0, data1, data2, data3;
    always @(*) begin
        data0 = 8'b0;
        data1 = 8'b0;
        data2 = 8'b0;
        data3 = 8'b0;
        case (addr)
            2'b00: data0 = data;
            2'b01: data1 = data;
            2'b10: data2 = data;
            2'b11: data3 = data;
        endcase
    end

    wire [7:0] mem0, mem1, mem2, mem3;

    byte_memory U0 (.data(data0), .store(store0), .memory(mem0));
    byte_memory U1 (.data(data1), .store(store1), .memory(mem1));
    byte_memory U2 (.data(data2), .store(store2), .memory(mem2));
    byte_memory U3 (.data(data3), .store(store3), .memory(mem3));

  
    always @(*) begin
        case (addr)
            2'b00: memory = mem0;
            2'b01: memory = mem1;
            2'b10: memory = mem2;
            2'b11: memory = mem3;
        endcase
    end

endmodule
