`timescale 1ns / 1ps

module eth_tb;
    reg phy_clk;
    reg start_but;
    wire [7:0] mii_data; 
    wire mii_tx_enable;
    reg mii_crs;
    integer file;
    integer byte_count;
    
    ethernet_tx dut (
        .phy_clk(phy_clk),
        .start_but(start_but),
        .mii_data(mii_data),
        .mii_tx_enable(mii_tx_enable),
        .mii_crs(mii_crs)
    );

    always @(posedge phy_clk) begin
        if (mii_tx_enable == 1 && byte_count  < 77) begin
            $fwrite(file, "%02h ", mii_data);
            byte_count = byte_count + 1;
            
            if (byte_count % 16 == 0) begin
                $fwrite(file, "\n");
            end
        end
    end
    
    initial begin 
        phy_clk = 1;
        forever #5 phy_clk = ~phy_clk;
    end

    initial begin
        file = $fopen("output.txt", "w");
        if (!file) begin
            $display("Can't open file");
            $finish;
        end
        // Initialising of variables
        start_but = 0;  
        mii_crs = 0;
        byte_count = 0;
        
        // Testbench itself starts
        #20;
        start_but = 1;  
        // Don't ask me why, it's Ethernet logic)
        mii_crs = 0;
        #10000;
        
        $fclose(file);
        $display("Executed successfully! %0d bytes written", byte_count);
        $finish;
    end


endmodule
