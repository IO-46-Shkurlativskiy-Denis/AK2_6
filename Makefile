ifneq ($(KERNELRELEASE),)
include Kbuild
else
# normal makefile
KDIR ?= /root/repos/linux-stable
CROSS_COMPILE ?= arm-linux-gnueabihf-

default:
	$(MAKE) -C $(KDIR) M=$$PWD ARCH=arm CROSS_COMPILE="$(CROSS_COMPILE)"
	cp hello.ko hello.ko.unstripped
	$(CROSS_COMPILE)strip -g hello.ko

clean:
	$(MAKE) -C $(KDIR) M=$$PWD ARCH=arm CROSS_COMPILE="$(CROSS_COMPILE)" clean
	rm -f hello.ko.unstripped

%.s %.i: %.c
	$(MAKE) -C $(KDIR) M=$$PWD ARCH=arm CROSS_COMPILE="$(CROSS_COMPILE)" $@
endif
