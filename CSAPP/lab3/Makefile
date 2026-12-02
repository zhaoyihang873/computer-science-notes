# Student's Makefile for the CS:APP Performance Lab
TEAM = bovik
VERSION = 1
HANDINDIR = 

CC = gcc
CFLAGS = -Wall -O2 -std=gnu11
LIBS = -lm

OBJS = driver.o kernels.o fcyc.o clock.o

all: driver

driver.o: defs.h config.h fcyc.h
kernels.o: defs.h
fcyc.o: fcyc.h clock.h
clock.o: clock.h

driver: $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) $(LIBS) -o driver

handin:
	cp kernels.c $(HANDINDIR)/$(TEAM)-$(VERSION)-kernels.c

clean: 
	-rm -f $(OBJS) driver core *~ *.o


