//Include Directories
+incdir+$(RTL)/
+incdir+$(VERIF)/
+incdir+$(VERIF)/AXI_ENV/
+incdir+$(VERIF)/env/
+incdir+$(VERIF)/env/agent/
+incdir+$(VERIF)/ral/
+incdir+$(VERIF)/interface/
+incdir+$(VERIF)/seq/
+incdir+$(VERIF)/test/
+incdir+$(VERIF)/top/

//coverage files
$(VERIF)/AXI_ENV/axi_interconnect_wrapper.sv 
$(RTL)axi_master_interface_coupler_wrapper.v 
$(VERIF)/AXI_ENV/axi_SI_coupler_wrapper.sv 
$(RTL)axi_fifo.v 
$(RTL)axi_fifo_rd.v 
$(RTL)axi_fifo_wr.v 
$(RTL)axi_register.v 
$(RTL)axi_register_rd.v 
$(RTL)axi_register_wr.v 
$(RTL)axi_adapter.v 
$(RTL)axi_adapter_rd.v 
$(RTL)axi_adapter_wr.v 
$(RTL)axi_crossbar.v 
$(RTL)axi_crossbar_addr.v 
$(RTL)axi_crossbar_rd.v 
$(RTL)axi_crossbar_wr.v 
$(RTL)arbiter.v 
$(RTL)priority_encoder.v

