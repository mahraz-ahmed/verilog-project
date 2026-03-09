module hex_to_7seg (
    input [3:0] hex_digit,   // 4 wires coming in (0-15)
    output reg [6:0] seg     // 7 wires going out (a, b, c, d, e, f, g)
);

    // This block "watches" the input wires. 
    // If any wire changes, it re-calculates the output immediately.
    always @(*) begin
        case (hex_digit)
            // Pattern: {g, f, e, d, c, b, a}
            
            // For 0
            4'h0: seg = 7'b0111111; 
            
            // For 1
            4'h1: seg = 7'b0000110; 

            // For 2
            4'h2: seg = 7'b1110011; 

            // For 3
            4'h3: seg = 7'b1011011; 

            // For 4
            4'h4: seg = 7'b1100110; 

            // For 5
            4'h5: seg = 7'b1101101; 

            // For 6
            4'h6: seg = 7'b1111101; 

            // For 7
            4'h7: seg = 7'b0000111; 

            // For 8
            4'h8: seg = 7'b1111111; 

            // For 9
            4'h9: seg = 7'b0000110; 
            
            default: seg = 7'b0000000; // Turn everything off if unknown
        endcase
    end

endmodule