
// Project: Traffic light controller with emergency priority

`timescale 1ms/1us

module Traffic_Light_Controller(
    input  wire clk,
    input  wire rst,

    input  wire em_M1,
    input  wire em_M2,
    input  wire em_MT,
    input  wire em_S,

    output reg [2:0] light_M1,
    output reg [2:0] light_M2,
    output reg [2:0] light_MT,
    output reg [2:0] light_S
);

    parameter S1 = 3'd0,
              S2 = 3'd1,
              S3 = 3'd2,
              S4 = 3'd3,
              S5 = 3'd4,
              S6 = 3'd5,

              EM_M1 = 3'd6,
              EM_M2 = 3'd7,
              EM_MT = 4'd8, 
              EM_S  = 4'd9;

    reg [3:0] ps;
    reg [3:0] count;

    parameter sec7 = 7,
              sec5 = 5,
              sec3 = 3,
              sec2 = 2;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ps    <= S1;
            count <= 0;
        end

        else if (em_M1) begin
            ps    <= EM_M1;
            count <= 0;
        end
        else if (em_M2) begin
            ps <= EM_M2;
            count <= 0;
        end
         else if (em_MT) begin
        ps    <= EM_MT;
        count <= 0;
        end
        else if (em_S) begin
            ps    <= EM_S;
            count <= 0;
        end
        else begin
            case(ps)
                S1: if (count < sec7) begin 
                  ps <= S1; 
                  count <= count + 1; 
                  end
                    else begin 
                      ps <= S2; 
                      count <= 0; 
                      end

                S2: if (count < sec2) begin 
                  ps <= S2; 
                  count <= count + 1; 
                  end
                    else begin 
                      ps <= S3; 
                      count <= 0; 
                      end

                S3: if (count < sec5) begin 
                  ps <= S3; 
                  count <= count + 1; 
                  end
                    else begin 
                      ps <= S4; 
                      count <= 0; 
                      end

                S4: if (count < sec2) begin 
                  ps <= S4; 
                  count <= count + 1; 
                  end
                    else begin 
                      ps <= S5; 
                      count <= 0; 
                      end

                S5: if (count < sec3) begin 
                  ps <= S5; 
                  count <= count + 1; 
                  end
                    else begin 
                      ps <= S6; 
                      count <= 0; 
                      end

                S6: if (count < sec2) begin 
                  ps <= S6; 
                  count <= count + 1; 
                  end
                    else begin 
                      ps <= S1; 
                      count <= 0; 
                      end

                default: ps <= S1;
            endcase
        end
    end

    always @(*) begin
        light_M1 = 3'b100;
        light_M2 = 3'b100;
        light_MT = 3'b100;
        light_S  = 3'b100;

        case(ps)

            EM_M1: begin
                light_M1 = 3'b001;
                light_M2 = 3'b100;
                light_MT = 3'b100;
                light_S  = 3'b100;
            end
            EM_M2: begin
                light_M1 = 3'b100;
                light_M2 = 3'b001;
                light_MT = 3'b100;
                light_S  = 3'b100;
            end
            EM_MT: begin
                light_M1 = 3'b100;
                light_M2 = 3'b100;
                light_MT = 3'b001;
                light_S  = 3'b100;
            end
            EM_S: begin
                light_M1 = 3'b100;
                light_M2 = 3'b100;
                light_MT = 3'b100;
                light_S  = 3'b001;
            end

            S1: begin light_M1=3'b001; 
                      light_M2=3'b001; end
            S2: begin light_M2=3'b010; end
            S3: begin light_MT=3'b001; end
            S4: begin light_MT=3'b010; end
            S5: begin light_S =3'b001; end
            S6: begin light_S =3'b010; end

        endcase
    end

endmodule



