 //***********************************************************************************************************************************************************
 //	File_name   : interconnect_extended_test.sv
 //     Description : This class is going to test the proper routing of packets to the respective slave slave from respective master by using slave address
 //***********************************************************************************************************************************************************
`include "axi_defines.svh"
class axi_interconnect_basic_test extends axi_interconnect_base_test;
   `uvm_component_utils(axi_interconnect_basic_test)

   extern function new(string name, uvm_component parent = null);
   extern virtual function void build_phase(uvm_phase phase);
   extern task run_phase (uvm_phase phase);
      bit [31:0] arr1[6];
      bit [31:0] arr_address1[6];
      bit [31:0] arr_address2[6];
      bit [31:0] arr_address3[6];
endclass

   //constructor
   function axi_interconnect_basic_test::new(string name, uvm_component parent = null);
      super.new(name, parent);
   endfunction
   
   //build_phase
   function void axi_interconnect_basic_test::build_phase(uvm_phase phase);
      super.build_phase(phase);  
   endfunction: build_phase
   
   //run_phase
   task axi_interconnect_basic_test::run_phase (uvm_phase phase);
      logic [1:0] 		   resp;   
      logic [`AXI_MAX_DW-1:0] wr_data        [];
      logic [`AXI_MAX_DW-1:0] rd_data        [];
      logic [`AXI_MAX_DW-1:0] rd_data_single;
      logic [1:0]  rresp[];
      logic [1:0]  bresp;
      int  	data;
      int          burst_length;
     
      //axi_seq_item instances
      axi_seq_item tr[];
      axi_seq_item t;
      //master read and write sequences handles
      axi_master_write_seq   wr_seq;
      axi_master_read_seq    rd_seq;
      axi_pipeline_write_seq pw_seq,pw_seq1,pw_seq2,pw_seq3;
      axi_pipeline_read_seq  pr_seq,pr_seq1,pr_seq2,pr_seq3;
   
   
      `uvm_info("TRACE"," Interconnect_extended_test is running. Using read and write sequences", UVM_LOW);
      uvm_top.print_topology ();
      phase.raise_objection (this);
   
      rd_seq = axi_master_read_seq::type_id::create("rd_seq");
      wr_seq = axi_master_write_seq::type_id::create("wr_seq");
      pw_seq = axi_pipeline_write_seq::type_id::create("pw_seq");
      pw_seq1 = axi_pipeline_write_seq::type_id::create("pw_seq1");
      pw_seq2 = axi_pipeline_write_seq::type_id::create("pw_seq2");
      pw_seq3 = axi_pipeline_write_seq::type_id::create("pw_seq3");
      pr_seq = axi_pipeline_read_seq::type_id::create("pr_seq");
      pr_seq1 = axi_pipeline_read_seq::type_id::create("pr_seq1");
      pr_seq2 = axi_pipeline_read_seq::type_id::create("pr_seq2");
      pr_seq3 = axi_pipeline_read_seq::type_id::create("pr_seq3");
      
      #50ns;
      // master 0 --> 16 transactions of write and read to slave 0   
     // pipelined write
      burst_length = 5;
      wr_data = new[burst_length];   
      wr_data[0] = 16'h0001; 
      wr_data[1] = 16'h0002; 
      wr_data[2] = 16'h0003; 
      wr_data[3] = 16'h0004; 
      wr_data[4] = 16'h0005; 


     
      //data = 16'h0;
   fork
      begin
      for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq.write_burst(i*128, wr_data,burst_length, 2'b11, env.master_agt_0.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst(i*128,burst_length,env.master_agt_0.sqr,2);
         #30ns;
      end
      end
      
     begin
       for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq1.write_burst(i*128, wr_data,burst_length, 2'b11, env.master_agt_1.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq1.read_burst(i*128,burst_length,env.master_agt_1.sqr,2);
         #30ns;
      end
     end
 
     begin     
      for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq3.write_burst(i*128, wr_data,burst_length, 1'b1, env.master_agt_3.sqr,1);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq3.read_burst(i*128,burst_length,env.master_agt_3.sqr,1);
         #30ns;
      end
     end
    join

     // all master to slave 1
      for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq.write_burst('h2000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_0.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h2000+(i*4),burst_length,env.master_agt_0.sqr,2);
         #30ns;
      end
      
       for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq.write_burst('h2000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_1.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h2000+(i*4),burst_length,env.master_agt_1.sqr,2);
         #30ns;
      end

      for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq.write_burst('h2000+(i*4), wr_data,burst_length, 1, env.master_agt_3.sqr,1);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h2000+(i*4),burst_length,env.master_agt_3.sqr,1);
         #30ns;
      end

// to slave 2

     for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq.write_burst('h4000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_0.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h4000+(i*4),burst_length,env.master_agt_0.sqr,2);
         #30ns;
      end

       for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq.write_burst('h4000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_1.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h4000+(i*4),burst_length,env.master_agt_1.sqr,2);
         #30ns;
      end

        for(int i = 0; i < 5; i++) begin
         data = data + 1;
         pw_seq.write_burst('h4000+(i*4), wr_data,burst_length, 1, env.master_agt_3.sqr,1);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h4000+(i*4),burst_length,env.master_agt_3.sqr,1);
         #30ns;
      end






     //all master to slave 3
          for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h100000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_0.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h100000+(i*4),burst_length,env.master_agt_0.sqr,2);
         #30ns;
      end

          for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h100000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_1.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h100000+(i*4),burst_length,env.master_agt_1.sqr,2);
         #30ns;
      end

         for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h100000+(i*4), wr_data,burst_length, 1, env.master_agt_3.sqr,1);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h100000+(i*4),burst_length,env.master_agt_3.sqr,1);
         #30ns;
      end



    // all master to slave s4

     for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h200000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_0.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h200000+(i*4),burst_length,env.master_agt_0.sqr,2);
         #30ns;
      end


      for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h200000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_1.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h200000+(i*4),burst_length,env.master_agt_1.sqr,2);
         #30ns;
      end

       for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h200000+(i*4), wr_data,burst_length, 1, env.master_agt_3.sqr,1);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h200000+(i*4),burst_length,env.master_agt_3.sqr,1);
         #30ns;
      end



      // all master to slave 5 
      for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h202000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_0.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h202000+(i*4),burst_length,env.master_agt_0.sqr,2);
         #30ns;
      end


       for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h202000+(i*4), wr_data,burst_length, 2'b11, env.master_agt_1.sqr,2);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h202000+(i*4),burst_length,env.master_agt_1.sqr,2);
         #30ns;
      end

       for(int i = 0; i < 5; i++) begin
         pw_seq.write_burst('h202000+(i*4), wr_data,burst_length, 1, env.master_agt_3.sqr,1);
         #30ns;
      end

      #10000;
      for(int i = 0; i < 5; i++) begin
         pr_seq.read_burst('h202000+(i*4),burst_length,env.master_agt_3.sqr,1);
         #30ns;
      end

      #5000ns;
   
      phase.drop_objection (this);
     
   endtask




