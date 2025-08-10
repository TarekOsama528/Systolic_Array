module systolic_array_tb;
    parameter N_SIZE = 2; // Size of the matrix (N x N)
    parameter DATAWIDTH = 16;
    
    reg clk = 0;
    reg rst_n = 1;
    reg valid_in = 0;
    reg [DATAWIDTH-1:0] matrix_a_in [N_SIZE-1:0];
    reg [DATAWIDTH-1:0] matrix_b_in [N_SIZE-1:0];
    wire valid_out;
    wire [2*DATAWIDTH-1:0] matrix_c_out [N_SIZE-1:0];

    integer log_file;  // File descriptor
    
    systolic_array #(.DATAWIDTH(DATAWIDTH), .N_SIZE(N_SIZE)) dut (.*);
    
    always #5 clk = ~clk; //100 MHz clock
    
    // Monitoring process
    initial begin
        wait(log_file != 0); // Wait for file to be opened
        forever begin
            @(posedge clk); // Wait for clock edge
            $fwrite(log_file, "time: %0t\t Matrix_a_in:%p \t Matrix_b_in:%p \t Matrix_c_out:%p \t valid_in: %d \t valid_out: %d\n", 
                $time, matrix_a_in, matrix_b_in, matrix_c_out, valid_in, valid_out);
        end
    end
    
    initial begin

        // Open the log file 
        log_file = $fopen("file.log", "a");
        $fdisplay(log_file, "Simulation started at time %0t", $time);

        // Reset
        rst_n = 0;
        #20 rst_n = 1;
        
        //$monitor("%p", matrix_c_out);
        // Test Case 1: 3x3 Matrix Multiplication
        /*
        $fdisplay(log_file, "Test case 1: 3x3 Matrix Multiplication executed");
        @(posedge clk);
            matrix_a_in = {0,0,1};
            matrix_b_in = {0,0,2};
            valid_in = 1;

        @(posedge clk);
            matrix_a_in = {0,4,2};
            matrix_b_in = {0,1,4};

        @(posedge clk);
            matrix_a_in = {7,5,3};
            matrix_b_in = {3,5,6};

        @(posedge clk);
            matrix_a_in = {8,6,0};
            matrix_b_in = {7,9,0};

        @(posedge clk);
             matrix_a_in = {9,0,0};
             matrix_b_in = {8,0,0};

        @(posedge clk); 
            matrix_a_in = {0,0,1};
            matrix_b_in = {0,0,1};
            valid_in = 0;
            
        
        wait(valid_out);
        
        #100 $finish;
        */

        // Test Case 2: 4x4 Matrix Multiplication
        /*
         $fdisplay(log_file, "Test case 2: 4x4 Matrix Multiplication executed");
         @(posedge clk);
            matrix_a_in = {0,0,0,1};
            matrix_b_in = {0,0,0,1};
            valid_in = 1;

        @(posedge clk);
            matrix_a_in = {0,0,5,2};
            matrix_b_in = {0,0,1,1};

        @(posedge clk);
            matrix_a_in = {0,9,6,3};
            matrix_b_in = {0,1,1,1};

        @(posedge clk);
            matrix_a_in = {13,10,7,4};
            matrix_b_in = {1,1,1,1};

        @(posedge clk);
             matrix_a_in = {14,11,8,0};
             matrix_b_in = {1,1,1,0};

        @(posedge clk); 
            matrix_a_in = {15,12,0,0};
            matrix_b_in = {1,1,0,0};

        @(posedge clk); 
            matrix_a_in = {16,0,0,0};
            matrix_b_in = {1,0,0,0};

        @(posedge clk);
            matrix_a_in = {0,0,0,0};
            matrix_b_in = {0,0,0,0};
            valid_in = 0;
            
        wait(valid_out);
        
        #100 $finish;
        //*/

        // Test Case 3: 5x5 Matrix Multiplication
        /*
        $fdisplay(log_file, "Test case 3: 5x5 Matrix Multiplication executed");
        @(posedge clk);
            matrix_a_in = {0,0,0,0,1};
            matrix_b_in = {0,0,0,0,1};
            valid_in = 1;
        @(posedge clk);
            matrix_a_in = {0,0,0,6,2};
            matrix_b_in = {0,0,0,2,1};
        @(posedge clk);
            matrix_a_in = {0,0,11,7,3};
            matrix_b_in = {0,0,3,2,1};
        @(posedge clk);
            matrix_a_in = {0,16,12,8,4};
            matrix_b_in = {0,4,3,2,1};
        @(posedge clk);
            matrix_a_in = {21,17,13,9,5};
            matrix_b_in = {5,4,3,2,1};
        @(posedge clk);
            matrix_a_in = {22,18,14,10,0};
            matrix_b_in = {5,4,3,2,0};
        @(posedge clk);
            matrix_a_in = {23,19,15,0,0};
            matrix_b_in = {5,4,3,0,0};
        @(posedge clk);
            matrix_a_in = {24,20,0,0,0};
            matrix_b_in = {5,4,0,0,0};

        @(posedge clk);
            matrix_a_in = {25,0,0,0,0};
            matrix_b_in = {5,0,0,0,0};

        @(posedge clk);
            valid_in = 0;

        wait(valid_out);
        #100 $finish;
        */

         // Test Case 4: 2x2 Matrix Multiplication
        ///*
        $fdisplay(log_file, "Test case 4: 2x2 Matrix Multiplication executed");
        @(posedge clk);
            matrix_a_in = {0,6};
            matrix_b_in = {0,0};
            valid_in = 1;
        @(posedge clk);
            matrix_a_in = {3,2};
            matrix_b_in = {1,1};
        @(posedge clk);
            matrix_a_in = {4,0};
            matrix_b_in = {0,0};
        @(posedge clk);
            matrix_a_in = {0,0};
            matrix_b_in = {0,0};
            valid_in = 0;
            
        wait(valid_out);
        #100 $finish;
        //*/
    end
endmodule

