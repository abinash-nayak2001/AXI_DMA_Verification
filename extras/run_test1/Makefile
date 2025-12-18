#
#------------------------------------------------------------------------------
#   Copyright 2018 Mentor Graphics Corporation
#   All Rights Reserved Worldwide
#
#   Licensed under the Apache License, Version 2.0 (the
#   "License"); you may not use this file except in
#   compliance with the License.  You may obtain a copy of
#   the License at
#
#       http://www.apache.org/licenses/LICENSE-2.0
#
#   Unless required by applicable law or agreed to in
#   writing, software distributed under the License is
#   distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
#   CONDITIONS OF ANY KIND, either express or implied.  See
#   the License for the specific language governing
#   permissions and limitations under the License.
#------------------------------------------------------------------------------
FILELIST     ?= $(PROJ)/axi_dma_filelist.f
COV_FILELIST ?= $(PROJ)/cov_filelist.f
TEST1        ?= interconnect_extended_test         
TEST2        ?= axi_interconnect_reg_slice_test
LOG_DIR      ?= logs/$(TEST)
#SEED         ?= 123
#SEED         ?= random
SEED         ?= $(shell echo $$RANDOM)
COV          ?= 0
COUNTER      := $(shell date +%Y_%m_%d_%H_%M_%S)
OUTDIR       ?= $(TEST1)_$(SEED)_$(COUNTER)


help:
	@echo "Makefile Targets:"
	@echo "  all        : work, compile and run simulation "
	@echo "  work       : vlib work "
	@echo "  build      : Compile RTL and TB"
	@echo "  run        : Run the compiled simulation"
	@echo "  clean      : Remove generated files"
	@echo "  help       : Show this help message"

all: test_dir work build run1 cov report

test_dir:
	@echo "DT : $(COUNTER)"
	@echo "DIR : $(OUTDIR)"
	@mkdir -p $(OUTDIR)
work:
	@cd $(OUTDIR) && vlib work

build:work
	@cd $(OUTDIR) && vlog -f $(FILELIST) > compile.log
	@cd $(OUTDIR) && vlog -coveropt 3 +cover -f $(COV_FILELIST) >> compile.log 
run1:
	@cd $(OUTDIR) && vsim -voptargs=+acc -coverage -suppress 12003 -suppress 3053 -suppress 3009 -suppress 3839 +UVM_CONFIG_TRACE -c -do "run -all; coverage save -onexit -directive -codeAll 11may2;" -sv_seed $(SEED) axi_interconnect_top +UVM_TESTNAME="$(TEST1)" > sim1.log
run2:
	@cd $(OUTDIR) && vsim -voptargs=+acc -coverage -suppress 12003 -suppress 3053 -suppress 3009 -suppress 3839 +UVM_CONFIG_TRACE -c -do "run -all; coverage save -onexit -directive -codeAll 11may22;" -sv_seed $(SEED) axi_interconnect_top +UVM_TESTNAME="$(TEST2)" > sim2.log  

post_run:
ifeq ($(SEED), random)
	@SV_SEED=$$(grep "Sv_Seed" $(OUTDIR)/sim.log | awk -F= '{print $$2}' | tr -d ' '); \
	echo "Extracted seed: $$SV_SEED"; \
	SEED_DIR="$(TEST)_$${SV_SEED}_$(COUNTER)"; \
	mv $(OUTDIR) "$$SEED_DIR"; \
	echo "SEED_DIR : $$SEED_DIR"
endif
	
cov:
	vcover report -html 11may2
	vcover report -html 11may22
report:
	vcover merge 11may2 11may22
	#coverage save -onexit -directive -codeAll 11may
	firefox covhtmlreport/index.html&
	

