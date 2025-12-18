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
TEST         ?= axi_interconnect_4k_boundary_test
LOG_DIR      ?= logs/$(TEST)
#SEED        ?= random
COUNTER      := $(shell date +%Y_%m_%d_%H_%M_%S)
SEED         ?= $(shell echo $$RANDOM)
OUTDIR       := $(TEST)_$(SEED)_$(COUNTER)
COV_REPORT   := coverage.ucdb



help:
	@echo "Makefile Targets:"
	@echo "  all        : work, compile and run simulation "
	@echo "  work       : vlib work "
	@echo "  build      : Compile RTL and TB"
	@echo "  run        : Run the compiled simulation"
	@echo "  clean      : Remove generated files"
	@echo "  help       : Show this help message"

all: test_dir work build run cov

test_dir:
	@echo "DT : $(COUNTER)"
	@echo "DIR : $(OUTDIR)"
	@mkdir -p $(OUTDIR)
work:
	@cd $(OUTDIR) && vlib work

build:work
	@cd $(OUTDIR) && vlog -f $(FILELIST) > compile.log
	@cd $(OUTDIR) && vlog -cover bcest -f $(COV_FILELIST) >> compile.log 
run1:	
	vsim -coverage -c -sv_seed $SEED \
	-do "run -all; coverage save -onexit $COV_REPORT; quit" \
  +UVM_TESTNAME=$TEST +UVM_CONFIG_TRACE \
  work.axi_interconnect_top \
  -suppress 12003 -suppress 3053 -suppress 3009 -suppress 3839 \
  > sim.log
run:
	@cd $(OUTDIR) && vsim -voptargs=+acc -coverage -suppress 12003 -suppress 3053 -suppress 3009 -suppress 3839 +UVM_CONFIG_TRACE -c -do "run -all; coverage save -onexit $(COV_REPORT); quit" -sv_seed $(SEED) axi_interconnect_top +UVM_TESTNAME="$(TEST)" > sim.log  
#		@cd $(OUTDIR) && vsim -coverage -suppress 12003 -suppress 3053 -suppress 3009 -suppress 3839 +UVM_CONFIG_TRACE -c -do "run -all" coverage save -onexit $(COV_REPORT)" -sv_seed $(SEED) axi_interconnect_top +UVM_TESTNAME="$(TEST)" > sim.log 
	#vsim -c -coverage -do "run -all; coverage save -onexit $(COV_REPORT); quit" $(TOP_MODULE)

cov_run:
	@cd $(OUTDIR) && vsim -voptargs=+acc -coverage -suppress 12003 -suppress 3053 -suppress 3009 -suppress 3839 +UVM_CONFIG_TRACE -c -do "run -all; coverage save -onexit -directive -codeAll 11may2;" -sv_seed $(SEED) axi_interconnect_top +UVM_TESTNAME="$(TEST)" > sim.log  

post_run:
ifeq ($(SEED), random)
	@SV_SEED=$$(grep "Sv_Seed" $(OUTDIR)/sim.log | awk -F= '{print $$2}' | tr -d ' '); \
	echo "Extracted seed: $$SV_SEED"; \
	SEED_DIR="$(TEST)_$${SV_SEED}_$(COUNTER)"; \
	mv $(OUTDIR) "$$SEED_DIR"; \
	echo "SEED_DIR : $$SEED_DIR"
endif
	
cov:
	vcover report $(COV_REPORT) -details -all -output cov_report.txt
