`timescale 1ms/1us

module smart_traffic_light_TB;

    reg clk, rst;
    reg em_M1, em_M2, em_MT, em_S;
    wire [2:0] light_M1, light_M2, light_MT, light_S;

    Traffic_Light_Controller dut (
        .clk(clk),
        .rst(rst),
        .em_M1(em_M1),
        .em_M2(em_M2),
        .em_MT(em_MT),
        .em_S(em_S),
        .light_M1(light_M1),
        .light_M2(light_M2),
        .light_MT(light_MT),
        .light_S(light_S)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, smart_traffic_light_TB);
    end

    initial begin
        // Reset
        rst = 1;
        em_M1=0; em_M2=0; em_MT=0; em_S=0;
        #10;  
        rst = 0;

        // Normal FSM 
        #50;

        // Emergency on M1
        em_M1 = 1;
        #20;
        em_M1 = 0;

        // Emergency on M2
        #20;
        em_M2 = 1;
        #15;
        em_M2 = 0;

        // Emergency on S
        #20;
        em_S = 1;
        #10;
        em_S = 0;

        // Normal FSM
        #10000;   

        $finish;
    end

endmodule