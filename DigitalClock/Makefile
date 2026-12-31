COPTS = --binary --trace -Wall -Wno-UNDRIVEN -Wno-UNUSEDSIGNAL -Wno-WIDTHTRUNC --Mdir out --top-module DigitalClockTB -o DigitalClockExe


DPATH = /home/amu/shared/repo/Digital-Clock-FPGA/DigitalClock

SRC = vsrc/DigitalClockTop.sv
SRC += vsrc/UnitCount.sv


SRC += tb/DigitalClockTB.sv

all:	compile

compile:	${SRC}
	verilator ${COPTS} ${SRC}

test1:
	cd ${DPATH}/test/test1 && ../../out/DigitalClockExe +TEST=1 | tee test1Log.txt

test2:	
	cd ${DPATH}/test/test2 && ../../out/DigitalClockExe +TEST=2 | tee test2Log.txt

test3:	
	cd ${DPATH}/test/test3 && ../../out/DigitalClockExe +TEST=3 | tee test3Log.txt
