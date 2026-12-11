ifneq ($(KERNELRELEASE),)
obj-m := hello.o
ifeq ($(LAB6_DEBUG),1)
ccflags-y += -DLAB6_DEBUG
endif
else
KDIR ?= /lib/modules/$(shell uname -r)/build

.PHONY: all modules clean
all: modules

modules clean:
	$(MAKE) -C "$(KDIR)" M="$(CURDIR)" $@
endif
