module ethernet_tx (
    input wire phy_clk,    // Такт PHY
    input wire start_but,
    
    // GMII интерфейс PHY
    output reg [7:0] mii_data,    // 8 бит данных
    output reg mii_tx_enable,     // Разрешение передачи
    input wire mii_crs            // Сеть свободна, 
);


function [15:0] checksum (input start, input stop);
  reg [31:0] sum;
  integer i;
  begin
      sum = 0;
    for (i = start; i < stop+1; i=i+2) begin
      sum = sum + {packet_rom[i], packet_rom[i+1]};
    end
    //overflow
    while (sum[31:16] != 0) begin
      sum = sum[15:0] + sum[31:16];  
    end
    checksum = ~sum[15:0];
  end
endfunction

  
  localparam tot_length = 77;  //длина frame в байтах
    reg [7:0] byte_counter = 0;   // Счетчик байтов (0-63)
    reg [15:0] res_checksum;  //сюда запишем посчитанную checksum  
    reg [15:0] t_sum;
  reg state = 1'b0; //состояние fms 1-трансляция, 0-ожидание
    
    // Сюда мы сейчас сформируем и сложим frame
    reg [7:0] packet_rom [0:76];
    
    // memory initialisation 
    initial begin
        // Преамбула (8 байт)
        packet_rom[0] = 8'h55; 
        packet_rom[1] = 8'h55;
        packet_rom[2] = 8'h55; 
        packet_rom[3] = 8'h55;
        packet_rom[4] = 8'h55; 
        packet_rom[5] = 8'h55;
        packet_rom[6] = 8'h55; 
        packet_rom[7] = 8'hD5;
        
        // MAC назначения (Broadcast)
        packet_rom[8] = 8'hFF; 
        packet_rom[9] = 8'hFF;
        packet_rom[10] = 8'hFF; 
        packet_rom[11] = 8'hFF;
        packet_rom[12] = 8'hFF; 
        packet_rom[13] = 8'hFF;
        
        // MAC источника (random) 
        packet_rom[14] = 8'h00; 
        packet_rom[15] = 8'h1A;
        packet_rom[16] = 8'h2B; 
        packet_rom[17] = 8'h3C;
        packet_rom[18] = 8'h4D; 
        packet_rom[19] = 8'h5E;
        
        // EtherType IPv4 (это T/L поле, я не поняла, чё из 2 надо)
        packet_rom[20] = 8'h08; 
        packet_rom[21] = 8'h00;
        
        //IP-HEADER
        packet_rom[22] = 8'h45; //Версия=IPv4, IHL=5
        packet_rom[23] = 8'h00; //Precedence=0
        packet_rom[24] = 8'h00; //TL=51
        packet_rom[25] = 8'h33; //TL=51
        packet_rom[26] = 8'h01; //Identificator(for fragmentation)
        packet_rom[27] = 8'h10; //Identificator(for fragmentation)
        packet_rom[28] = 8'h00; //3 первые бита - флаги, дальше сдвиг
        packet_rom[29] = 8'h00; //сдвиг 0
        packet_rom[30] = 8'h40; //TTL - time to live, 64 iter
        packet_rom[31] = 8'h11; //Protocol=UDP
        packet_rom[32] = 8'h00; //checksum (0 yet)
        packet_rom[33] = 8'h00; //checksum (0 yet)
        //sourse ip  (random)
        packet_rom[34] = 8'h12; 
        packet_rom[35] = 8'h34; 
        packet_rom[36] = 8'h56; 
        packet_rom[37] = 8'h78;
        //destination ip (random)
        packet_rom[38] = 8'h23;
        packet_rom[39] = 8'h45; 
        packet_rom[40] = 8'h67; 
        packet_rom[41] = 8'h89;
        
        //дописываем checksum
        res_checksum = checksum(22, 44);
        packet_rom[32] = res_checksum[15:8];
        packet_rom[33] = res_checksum[7:0];
        

        // Playload 

        // UDP-header
        packet_rom[42] = 8'hC0; // Source Port
        packet_rom[43] = 8'h01; // Source Port
        packet_rom[44] = 8'hFF; // Destination Port
        packet_rom[45] = 8'hFE; // Destination Port
        packet_rom[46] = 8'h00; // Length=30
        packet_rom[47] = 8'h1E; // Length=30
        packet_rom[48] = 8'h00; // checksum (0 yet)
        packet_rom[49] = 8'h00; // checksum (0 yet)

        //Data itself
        packet_rom[50] = 8'h48; // 'H'
        packet_rom[51] = 8'h45; // 'E'
        packet_rom[52] = 8'h4C; // 'L'
        packet_rom[53] = 8'h4C; // 'L'
        packet_rom[54] = 8'h6F; // 'O'
        packet_rom[55] = 8'h20; // ' '
        packet_rom[56] = 8'h77; // 'W'
        packet_rom[57] = 8'h4F; // 'O'
        packet_rom[58] = 8'h72; // 'R'
        packet_rom[59] = 8'h6C; // 'L'
        packet_rom[60] = 8'h64; // 'D'
        packet_rom[61] = 8'h21; // '!'

      // Остальное - нули, чтобы data стала больше чем UDP заголовок 
      //(а он у меня 20 байт)
      // Сделаем 22 - 12 = 10
        for (int i = 62; i < 73; i = i + 1) begin
            packet_rom[i] = 8'h00;
        end 

        res_checksum = checksum(40, 61);
        packet_rom[48] = res_checksum[15:8];
        packet_rom[49] = res_checksum[7:0];


        // Checksum Ethernet-frame 
        packet_rom[73] = 8'hAE; 
        packet_rom[74] = 8'h0C; 
        packet_rom[75] = 8'h1B; 
        packet_rom[76] = 8'h15;
    end


//FSM
    always @(posedge phy_clk) begin
    //трансляция
    if (state == 1) begin
         //заканчиваем ттансляцию (+1 потому что byte_counter у меня это планируемый индекс)
         if (byte_counter == tot_length + 1) begin
        mii_data <= packet_rom[byte_counter];
        state <= 0;
            mii_tx_enable <= 0;
            byte_counter <= 0;
        end else begin
        mii_data <= packet_rom[byte_counter];
        byte_counter <= byte_counter + 1;
        end
    //начинаем трансляцию
      end else if (start_but == 1 && mii_crs == 0) begin
        state <= 1;
          mii_tx_enable <= 1;
          byte_counter <= 1;
          mii_data <= packet_rom[0];
      end
    end


  // core instantiation

  // ibert_7series_gtp_0 u_ibert_core
  //   (
  //     .phy_clk(phy_clk),
  //     .start_but(start_but),
  //     .mii_data(mii_data),
  //     .mii_tx_enable(mii_tx_enable),
  //     .mii_crs(mii_crs)
  //   );


endmodule
