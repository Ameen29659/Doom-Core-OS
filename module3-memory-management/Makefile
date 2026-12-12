obj-m += memstat.o

KDIR := /lib/modules/$(shell uname -r)/build
PWD := $(shell pwd)

all:
	$(MAKE) -C $(KDIR) M=$(PWD) modules
	gcc -Wall -O0 memtest.c -o memtest

clean:
	$(MAKE) -C $(KDIR) M=$(PWD) clean
	rm -f memtest

