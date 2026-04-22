(* DONT_TOUCH = "yes" *)
module dummy
(
    input e1_rxc,

    input e1_rxdv,
    input e1_rxer,
    input [7:0] e1_rxd,
    input e1_txen,
    input e1_txer,
    input [7:0] e1_txd,
    output out
);

    eth_rx_ila_0 ila_e0_rx
    (
        .clk    ( e1_rxc  ),
        .probe0 ( e1_rxdv ),
        .probe1 ( e1_rxer ),
        .probe2 ( e1_rxd  ),
        .probe3 ( e1_txen ),
        .probe4 ( e1_txer ),
        .probe5 ( e1_txd  )
    );

    assign out = ^ {
        e1_rxdv,
        e1_rxer,
        e1_rxd,
        e1_txen,
        e1_txer,
        e1_txd
    };

endmodule


