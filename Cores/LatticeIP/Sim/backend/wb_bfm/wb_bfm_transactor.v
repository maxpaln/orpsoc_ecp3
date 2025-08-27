module wb_bfm_transactor # (
  parameter                aw                    = 32,
  parameter                dw                    = 32,
  parameter                MEM_HIGH              = 32'hffffffff,
  parameter                MEM_LOW               = 0,
  parameter                TRANSACTIONS_PARAM    = 1000,
  parameter                SUBTRANSACTIONS_PARAM = 100,
  parameter                MAX_BURST_LEN         = 32,
  parameter                MAX_WAIT_STATES       = 8,
  parameter                CLASSIC_PROB          = 33,
  parameter                CONST_BURST_PROB      = 33,
  parameter                INCR_BURST_PROB       = 34,
  parameter                USER_WRITE_DATA       = 0,
  parameter                USER_BUFFER_DATA      = 0,
  parameter                USER_BURST_LEN        = 0,
  parameter                DO_WRITE_TRANSACTION  = 1,
  parameter                DO_READ_TRANSACTION   = 1,
  parameter                SEED_PARAM            = 0,
  parameter                VERBOSE               = 0
  ) (
  input                    wb_clk_i,
  input                    wb_rst_i,
  output [aw-1:0]          wb_adr_o,
  output [dw-1:0]          wb_dat_o,
  output [3:0]             wb_sel_o,
  output                   wb_we_o,
  output                   wb_cyc_o,
  output                   wb_stb_o,
  output [2:0]             wb_cti_o,
  output [1:0]             wb_bte_o,
  input  [dw-1:0]          wb_dat_i,
  input                    wb_ack_i,
  input                    wb_err_i,
  input                    wb_rty_i,
  output reg               done
);

  `include "wb_bfm_params.v"

  reg [dw-1:0]               user_wdata[0:MAX_BURST_LEN-1];
  reg [dw-1:0]               user_bdata[0:MAX_BURST_LEN-1];
  integer                    word;

  integer                    SEED;
  integer                    TRANSACTIONS;
  integer                    SUBTRANSACTIONS;

  // Grab CLI Values
  initial begin
    if(!$value$plusargs("transactions=%d", TRANSACTIONS))
      TRANSACTIONS    = TRANSACTIONS_PARAM;
    if(!$value$plusargs("subtransactions=%d", SUBTRANSACTIONS))
      SUBTRANSACTIONS = SUBTRANSACTIONS_PARAM;
    if(!$value$plusargs("seed=%d", SEED))
      SEED            = SEED_PARAM;
  end

  // Check Cycle Probability values add up to 100
  initial begin
    if ((CLASSIC_PROB + CONST_BURST_PROB + INCR_BURST_PROB) != 100) begin
      $display("ERROR: Wishbone Cycle Probability values must total 100. Current values total %0d:", (CLASSIC_PROB + CONST_BURST_PROB + INCR_BURST_PROB));
      $display("         Classic Cycle Probability                    : %0d", CLASSIC_PROB);
      $display("         Constant Address Burst Cycle Probability     : %0d", CONST_BURST_PROB);
      $display("         Incrementing Address Burst Cycle Probability : %0d", INCR_BURST_PROB);
      $finish(1);
    end
  end

  // Check config makes sense...
  initial begin
    if ((SUBTRANSACTIONS != 0) && ((DO_READ_TRANSACTION == 0) || (DO_WRITE_TRANSACTION == 0))) begin
      $display("ERROR: Disabling Write/Read Transactions only supported in basic mode (SUBTRANSACTIONS == 0)");
      $finish(1);
    end
  end

  wb_bfm_master #(
    .MAX_BURST_LEN           (MAX_BURST_LEN),
    .MAX_WAIT_STATES         (MAX_WAIT_STATES),
    .VERBOSE                 (VERBOSE)
  ) bfm (
    .wb_clk_i                (wb_clk_i),
    .wb_rst_i                (wb_rst_i),
    .wb_adr_o                (wb_adr_o),
    .wb_dat_o                (wb_dat_o),
    .wb_sel_o                (wb_sel_o),
    .wb_we_o                 (wb_we_o), 
    .wb_cyc_o                (wb_cyc_o),
    .wb_stb_o                (wb_stb_o),
    .wb_cti_o                (wb_cti_o),
    .wb_bte_o                (wb_bte_o),
    .wb_dat_i                (wb_dat_i),
    .wb_ack_i                (wb_ack_i),
    .wb_err_i                (wb_err_i),
    .wb_rty_i                (wb_rty_i)
  );

   /*Return a 2*aw array with the highest and lowest accessed addresses
    based on starting address and burst type
    TODO: Account for short wrap bursts. Fix for 8-bit mode*/
   function [2*aw-1:0] adr_range;
     input [aw-1:0]          adr_i;
     input [$clog2(MAX_BURST_LEN+1):0] len_i;
     input [2:0]             cycle_type_i;
     input [2:0]             burst_type_i;
     parameter               bpw = 4; //Bytes per word. Hardcoded to 4 (32-bit)
     reg [aw-1:0]            adr;
     reg [aw-1:0]            adr_high;
     reg [aw-1:0]            adr_low;
   begin
     if (bpw == 4) begin
       adr                   = adr_i[aw-1:2];
       case(cycle_type_i)
         CLASSIC_CYCLE : begin
           adr_high          = (adr+1)*bpw-1;
           adr_low           = adr*bpw;
         end
         CONST_BURST_CYCLE : begin
           adr_high          = (adr+1)*bpw-1;
           adr_low           = adr*bpw;
         end
         INCR_BURST_CYCLE : begin
           case (burst_type_i)
             LINEAR_BURST   : begin
               adr_high      = (adr+len_i)*bpw-1;
               adr_low       = adr*bpw;
             end
             WRAP_4_BURST   : begin
               adr_high      = (adr[aw-1:2]*4+4)*bpw-1;
               adr_low       = adr[aw-1:2]*4*bpw;
             end
             WRAP_8_BURST   : begin
               adr_high      = (adr[aw-1:3]*8+8)*bpw-1;
               adr_low       = adr[aw-1:3]*8*bpw;
             end
             WRAP_16_BURST  : begin
               adr_high      = (adr[aw-1:4]*16+16)*bpw-1;
               adr_low       = adr[aw-1:4]*16*bpw;
             end
             default : begin
               $error("%d : Illegal burst type (%b)", $time, burst_type_i);
               adr_range     = {2*aw{1'bx}};
             end
           endcase // case (burst_type)
         end
         default : begin // Assume EOB (CTI=111)
           $error("%d : Illegal cycle type (%b)", $time, cycle_type_i);
           adr_range     = {2*aw{1'bx}};
         end
       endcase
       adr_range             = {adr_high, adr_low};
     end
   end
   endfunction

   // Task to fill Write Data array. Set the USER_WRITE_DATA top level
   // parameter to any non-zero value to initialise from user_wdata[]. Otherwise
   // random data will be used.
   task fill_wdata_array;
     input  [31:0]            burst_length; 

     begin
       // Fill write data array
       for(word = 0; word <= burst_length-1; word = word + 1) begin
         if (USER_WRITE_DATA) begin
           bfm.write_data[word] = user_wdata[word];
         end else begin
           bfm.write_data[word] = $random;
         end
       end
     end
   endtask
   
   // Task to fill Buffer Data array. Set the USER_BUFFER_DATA top level
   // parameter to any non-zero value to initialise from user_bdata[].
   task fill_bdata_array;
     input  [31:0]            burst_length; 

     begin
       // Fill buffer data array
       for(word = 0; word <= burst_length-1; word = word + 1) begin
         bfm.buffer_data[word] = user_bdata[word];
       end
     end
   endtask
   
   integer                   burst_length;
   reg [2:0]                 burst_type;
   reg [2:0]                 cycle_type;
   integer                   cycle_type_prob;

   integer                   transaction;
   integer                   subtransaction;
  
   reg                       err;
  
   reg [aw-1:0]              t_address;
   reg [aw-1:0]              t_adr_high;
   reg [aw-1:0]              t_adr_low;
   reg [aw-1:0]              st_address;
   reg [aw-1:0]              st_adr_high;
   reg [aw-1:0]              st_adr_low;
   reg                       st_type;

   initial begin
      bfm.reset;
      done        = 0;
      st_type     = 0;
      err         = 0;

      $display("##############################################################");
      $display("############# Wishbone Master Test Configuration #############");
      $display("##############################################################");
      $display("");
      $display("%m:");
      $display("  Memory High Address   : %h", MEM_HIGH);
      $display("  Memory Low Address    : %h", MEM_LOW);
      $display("  Transactions          : %0d", TRANSACTIONS);
      $display("  Subtransactions       : %0d", SUBTRANSACTIONS);
      $display("  Max Burst Length      : %0d", MAX_BURST_LEN);
      $display("  Max Wait States       : %0d", MAX_WAIT_STATES);
      $display("  Classic Cycle Prob    : %0d", CLASSIC_PROB);
      $display("  Const Addr Cycle Prob : %0d", CONST_BURST_PROB);
      $display("  Incr Addr Cycle Prob  : %0d", INCR_BURST_PROB);
        $write("  Write Data            : ");
      if (USER_WRITE_DATA == 1) $display("User Specified"); else $display("Random");
        $write("  Buffer Data           : ");
      if (USER_BUFFER_DATA == 1) $display("User Specified"); else $display("Mirrors RAM");
        $write("  Do Write Transactions : ");
      if (DO_WRITE_TRANSACTION == 1) $display("Yes"); else $display("No");
        $write("  Do Read Transactions  : ");
      if (DO_READ_TRANSACTION == 1) $display("Yes"); else $display("No");
      $display("  $random Seed          : %0d", SEED);
      $display("  Verbosity             : %0d", VERBOSE);
      $display("");
      $display("############# Starting Wishbone Master Tests...  #############");
      $display("");

      for(transaction = 1 ; transaction <= TRANSACTIONS; transaction = transaction + 1) begin
        if (VERBOSE>0)
          $display("%m : Transaction: %0d/%0d", transaction, TRANSACTIONS);
        else if(!(transaction%(SUBTRANSACTIONS/10)))
          $display("%m : Transaction: %0d/%0d", transaction, TRANSACTIONS);

        // Generate the random value for the number of wait states. This will
        // be used for all of this transaction
        bfm.wait_states                 = {$random(SEED)} % (MAX_WAIT_STATES+1);
        if (VERBOSE>2)
          $display("  Number of Wait States for Transaction %0d is %0d", transaction, bfm.wait_states);

        if (SUBTRANSACTIONS == 0) begin
          // No subtransactions, just run basic test: Write Burst Transaction
          // followed by identical Read Burst Transaction.
          $display("  Running Basic Tests Only. To run fully randomised tests set number of subtransactions >= 1");
         
          // Check if initial base address and max burst length lie within
          // MEM_HIGH/MEM_LOW bounds. If not, regenerate random values until condition met.
          t_adr_high  = 0;
          t_adr_low   = 0;
          while((t_adr_high > MEM_HIGH) || (t_adr_low < MEM_LOW) || (t_adr_high == t_adr_low)) begin
            t_address                   = (MEM_LOW + ({$random(SEED)} % (MEM_HIGH-MEM_LOW))) &  {{aw-2{1'b1}},2'b00};
            cycle_type_prob             = ({$random(SEED)} % 100);
            burst_type                  = ({$random(SEED)} % 4);

            if ((CLASSIC_PROB != 0) && (cycle_type_prob <= CLASSIC_PROB)) begin
              cycle_type                = 3'b000;
            end else if (((CLASSIC_PROB + CONST_BURST_PROB) != 0) && (cycle_type_prob <= (CLASSIC_PROB + CONST_BURST_PROB))) begin
              cycle_type                = 3'b001;
            end else begin
              cycle_type                = 3'b010;
            end

            if (cycle_type == CLASSIC_CYCLE) begin
              burst_length              = 1;
            end else if (USER_BURST_LEN != 0) begin
              burst_length              = USER_BURST_LEN;
            end else begin
              burst_length              = ({$random(SEED)} % MAX_BURST_LEN) + 1;
            end
            //burst_length                = (cycle_type == CLASSIC_CYCLE) ? 1 : ({$random(SEED)} % MAX_BURST_LEN) + 1;
            {t_adr_high,t_adr_low}      = adr_range(t_address, burst_length, cycle_type, burst_type);
          end

          if (DO_WRITE_TRANSACTION) begin
            // Write Transaction
            if (VERBOSE>0)
              $display("  Transaction %0d (Write): Start Address: %h, Cycle Type: %b, Burst Type: %b, Burst Length: %0d", transaction, t_address, cycle_type, burst_type, burst_length);
          
            // Fill Write Array then Send the Write Transaction
            fill_wdata_array(burst_length);
            bfm.write_burst(t_adr_low, t_address, 4'hf, cycle_type, burst_type, burst_length, err);
          end

          if (DO_READ_TRANSACTION) begin
            // Read data can be read back from wishbone memory.
            if (VERBOSE>0)
              $display("  Transaction %0d (Read): Start Address: %h, Cycle Type: %b, Burst Type: %b, Burst Length: %0d", transaction, t_address, cycle_type, burst_type, burst_length);
            if (USER_BUFFER_DATA)
              fill_bdata_array(burst_length);

            bfm.read_burst_comp(t_adr_low, t_address, 4'hf, cycle_type, burst_type, burst_length, err);

            if (VERBOSE>0)
              $display("Transaction %0d Completed Successfully (Start Address: %h, Cycle Type: %b, Burst Type=%b, Burst Length=%0d)", transaction, t_address, cycle_type, burst_type, burst_length);
          end
        end else begin
          // Fully randomised test suite.

          // Check if initial base address and max burst length lie within
          // MEM_HIGH/MEM_LOW bounds. If not, regenerate random values until condition met.
          t_adr_high  = 0;
          t_adr_low   = 0;
          while((t_adr_high > MEM_HIGH) || (t_adr_low < MEM_LOW) || (t_adr_high == t_adr_low)) begin
            t_address                   = (MEM_LOW + ({$random(SEED)} % (MEM_HIGH-MEM_LOW))) & {{aw-2{1'b1}},2'b00};
            {t_adr_high,t_adr_low}      = adr_range(t_address, MAX_BURST_LEN, INCR_BURST_CYCLE, LINEAR_BURST);
          end

          // Write Transaction
          if (VERBOSE>0)
            $display("  Transaction %0d Initialisation (Write): Start Address: %h, Burst Length: %0d", transaction, t_address, MAX_BURST_LEN);
          
          // Fill Write Array then Send the Write Transaction
          fill_wdata_array(MAX_BURST_LEN);
          bfm.write_burst(t_address, t_address, 4'hf, INCR_BURST_CYCLE, LINEAR_BURST, MAX_BURST_LEN, err);

          // Read data can be read back from wishbone memory.
          if (VERBOSE>0)
            $display("  Transaction %0d Initialisation (Read): Start Address: %h, Burst Length: %0d", transaction, t_address, MAX_BURST_LEN);
          bfm.read_burst_comp(t_address, t_address, 4'hf, INCR_BURST_CYCLE, LINEAR_BURST, MAX_BURST_LEN, err);

          if (VERBOSE>0)
            $display("Transaction %0d initialisation ok (Start Address: %h, Cycle Type: %b, Burst Type: %b, Burst Length: %0d)", transaction, t_address, INCR_BURST_CYCLE, LINEAR_BURST, MAX_BURST_LEN);

          // Start subtransaction loop.
          for (subtransaction = 1; subtransaction <= SUBTRANSACTIONS ; subtransaction = subtransaction + 1) begin
            if (VERBOSE>0)
              $display("%m : Subtransaction: %0d/%0d", subtransaction, SUBTRANSACTIONS);
            else if(!(subtransaction%(SUBTRANSACTIONS/10)))
              $display("%m : Subtransaction: %0d/%0d", subtransaction, SUBTRANSACTIONS);

            // Transaction Type: 0=Read, 1=Write
            st_type                     = {$random(SEED)} % 2;

            // Repeat check for MEM_LOW/MEM_HIGH bounds
            st_adr_high = 0;
            st_adr_low  = 0;
            while((st_adr_high > t_adr_high) || (st_adr_low < t_adr_low) || (st_adr_high == st_adr_low)) begin
              st_address                = (t_adr_low + {$random(SEED)} % (t_adr_high-t_adr_low)) & {{aw-2{1'b1}},2'b00};
              cycle_type_prob           = ({$random(SEED)} % 100);
              burst_type                = ({$random(SEED)} % 4);

              if ((CLASSIC_PROB != 0) && (cycle_type_prob <= CLASSIC_PROB)) begin
                cycle_type              = 3'b000;
              end else if (((CLASSIC_PROB + CONST_BURST_PROB) != 0) && (cycle_type_prob <= (CLASSIC_PROB + CONST_BURST_PROB))) begin
                cycle_type              = 3'b001;
              end else begin
                cycle_type              = 3'b010;
              end

              if (cycle_type == CLASSIC_CYCLE) begin
                burst_length            = 1;
              end else if (USER_BURST_LEN != 0) begin
                burst_length            = USER_BURST_LEN;
              end else begin
                burst_length            = ({$random(SEED)} % MAX_BURST_LEN) + 1;
              end
              //burst_length              = (cycle_type == CLASSIC_CYCLE) ? 1 : ({$random(SEED)} % MAX_BURST_LEN) + 1;
              {st_adr_high, st_adr_low} = adr_range(st_address, burst_length, cycle_type, burst_type);
            end

            if (~st_type) begin
              if (VERBOSE>0)
                $display("  Subtransaction %0d.%0d (Read): Start Address: %h, Cycle Type: %b, Burst Type: %b, Burst Length: %0d", transaction, subtransaction, st_address, cycle_type, burst_type, burst_length);

              // Send Read Transaction
              bfm.read_burst_comp(t_address, st_address, 4'hf, cycle_type, burst_type, burst_length, err);
             
            end else begin
              if (VERBOSE>0)
                $display("  Subtransaction %0d.%0d (Write): Start Address: %h, Cycle Type: %b, Burst Type: %b, Burst Length: %0d", transaction, subtransaction, st_address, cycle_type, burst_type, burst_length);

              // Fill Write Array then Send the Write Transaction
              fill_wdata_array(burst_length);
              bfm.write_burst(t_address, st_address, 4'hf, cycle_type, burst_type, burst_length, err);
              
            end // if (st_type)

            if (VERBOSE>0)
              $display("  Subtransaction %0d.%0d Completed Successfully", transaction, subtransaction);
          end // for (subtransaction=0;...

          // Final consistency check... 
          if (VERBOSE>0)
            $display("Transaction %0d Buffer Consistency Check: Start Address: %h, Burst Length: %0d", transaction, t_address, MAX_BURST_LEN);
          bfm.read_burst_comp(t_address, t_address, 4'hf, INCR_BURST_CYCLE, LINEAR_BURST, MAX_BURST_LEN, err);

          if (VERBOSE>0)
            $display("Transaction %0d Completed Successfully", transaction);

        end // if (SUBTRANSACTIONS == 0)

        // Clear Buffer Data before next transaction
        bfm.clear_buffer_data;
      end // for (transaction=0;...
      done = 1;
   end
   
endmodule
