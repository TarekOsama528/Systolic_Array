// Processing Element (PE) module
    module PE #(parameter DATAWIDTH = 16) (
        input clk,
        input rst_n,
        input valid_in,
        input [DATAWIDTH-1:0] a_in,
        input [DATAWIDTH-1:0] b_in,
        output reg [DATAWIDTH-1:0] a_out,
        output reg [DATAWIDTH-1:0] b_out,
        output reg [2*DATAWIDTH-1:0] c_out
    );
        always @(posedge clk or negedge rst_n) begin
            if (!rst_n) begin
                a_out <= 0;
                b_out <= 0;
                c_out <= 0;
            end else if (valid_in) begin
                a_out <= a_in;
                b_out <= b_in;
                c_out <= c_out + (a_in * b_in);
            end
        end
    endmodule

module systolic_array #(
    parameter DATAWIDTH = 16,
    parameter N_SIZE = 5
) (
    input wire clk,
    input wire rst_n,
    input wire valid_in,
    input wire [DATAWIDTH-1:0] matrix_a_in [N_SIZE-1:0],
    input wire [DATAWIDTH-1:0] matrix_b_in [N_SIZE-1:0],
    output reg valid_out,
    output reg [2*DATAWIDTH-1:0] matrix_c_out [N_SIZE-1:0]
);

    // Internal wiring
    wire [DATAWIDTH-1:0] a_wire [0:N_SIZE-1][0:N_SIZE];  // +1 for termination
    wire [DATAWIDTH-1:0] b_wire [0:N_SIZE][0:N_SIZE-1];  // +1 for termination
    wire [2*DATAWIDTH-1:0] c_wire [0:N_SIZE-1][0:N_SIZE-1];
    

    // Input feeding
    generate
        // Feed A into left edge (row-wise)
        for (genvar i = 0; i < N_SIZE; i++) begin
            assign a_wire[i][0] = matrix_a_in[i];
            assign a_wire[i][N_SIZE] = 0;  // Terminate right edge
        // Feed B into top edge (column-wise)
            assign b_wire[0][i] = matrix_b_in[i];
            assign b_wire[N_SIZE][i] = 0;  // Terminate bottom edge
        end
    endgenerate

    // PE array instantiation
    generate
        for (genvar i = 0; i < N_SIZE; i++) begin : row
            for (genvar j = 0; j < N_SIZE; j++) begin : col
                    PE #(.DATAWIDTH(DATAWIDTH)) pe (
                    .clk(clk),
                    .rst_n(rst_n),
                    .valid_in(i== 0 || j == 0 ? valid_in : 1'b1), // Only first row/column gets valid_in
                    .a_in(a_wire[i][j]),
                    .b_in(b_wire[i][j]),
                    .a_out(a_wire[i][j+1]),
                    .b_out(b_wire[i+1][j]),
                    .c_out(c_wire[i][j])
                );
            end
        end
    endgenerate

    reg [$clog2(N_SIZE):0] row_count;
    integer i;
    // Valid signal generation
    reg [2*N_SIZE-2:0] valid_pipe;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_pipe <= 0;
            valid_out <= 0;
            row_count <= 0;
            for (i = 0; i < N_SIZE; i++)
                matrix_c_out[i] <= 0;  // Initialize output matrix
        end else begin
            valid_pipe <= {valid_pipe[2*N_SIZE-3:0], valid_in};
            valid_out <= (row_count == N_SIZE)? 1'b0:valid_pipe[2*N_SIZE-2];
        end
    end

    // Output assignment (sequential rows)
    always @(posedge clk) begin
            if ((valid_pipe[2*N_SIZE-2]|valid_out) && row_count < N_SIZE) begin
                matrix_c_out = c_wire[row_count];  // Output entire row
                row_count <= row_count + 1;
            end
        end
endmodule

