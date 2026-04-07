module ethernet_rx_only
(
    input                           sys_clk_p,                    //system clock positive
    input                           sys_clk_n,                    //system clock negative 

    //ethernet 1
    output                          e1_reset,                     //phy reset
    output                          e1_mdc,                       //phy emdio clock
    inout                           e1_mdio,                      //phy emdio data
    input	                        e1_rxc,                       //125Mhz ethernet gmii rx clock
    input                           e1_rxdv,                      //GMII recieving data valid
    input                           e1_rxer,                      //GMII recieving data error                    
    input [7:0]                     e1_rxd,                       //GMII recieving data        

    input                           e1_txc,                       //25Mhz ethernet mii tx clock         
    output                          e1_gtxc,                      //125Mhz ethernet gmii tx clock  
    output                          e1_txen,                      //GMII sending data valid    
    output                          e1_txer,                      //GMII sending data error                   
    output[7:0]                     e1_txd,                       //GMII sending data  

    //ethernet 2
    output                          e2_reset,                     //phy reset
    output                          e2_mdc,                       //phy emdio clock
    inout                           e2_mdio,                      //phy emdio data
    input	                        e2_rxc,                       //125Mhz ethernet gmii rx clock
    input                           e2_rxdv,                      //GMII recieving data valid
    input                           e2_rxer,                      //GMII recieving data error                    
    input [7:0]                     e2_rxd,                       //GMII recieving data          

    //ethernet 3
    output                          e3_reset,                     //phy reset
    output                          e3_mdc,                       //phy emdio clock
    inout                           e3_mdio,                      //phy emdio data
    input	                        e3_rxc,                       //125Mhz ethernet gmii rx clock
    input                           e3_rxdv,                      //GMII recieving data valid
    input                           e3_rxer,                      //GMII recieving data error                    
    input [7:0]                     e3_rxd,                       //GMII recieving data          

    //ethernet 4
    output                          e4_reset,                     //phy reset
    output                          e4_mdc,                       //phy emdio clock
    inout                           e4_mdio,                      //phy emdio data
    input	                        e4_rxc,                       //125Mhz ethernet gmii rx clock
    input                           e4_rxdv,                      //GMII recieving data valid
    input                           e4_rxer,                      //GMII recieving data error                    
    input [7:0]                     e4_rxd,                       //GMII recieving data          
); 

wire                                sys_clk;                      //single end clock 
IBUFGDS sys_clk_ibufgds
(
    .O                          (   sys_clk     ),
    .I                          (   sys_clk_p   ),
    .IB                         (   sys_clk_n   )
);      

assign e1_reset                     = 1'b1;
assign e1_mdc                       = 1'bz;
assign e1_mdio                      = 1'bz;

