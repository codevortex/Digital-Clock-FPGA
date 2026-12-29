COPTS = --binary --trace -Wall -Wno-UNDRIVEN -Wno-UNUSEDSIGNAL -Wno-WIDTHTRUNC --Mdir out --top-module DigitalClockTB -o DigitalClockExe


SRC = vsrc/DigitalClockTop.sv
SRC += vsrc/UnitCount.sv


SRC += tb/DigitalClockTB.sv

all:	compile

compile:	${SRC}
	verilator ${COPTS} ${SRC}

