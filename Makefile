CC ?= cc
PREFIX ?= /usr/local
MODULE_DIR ?= $(shell pkg-config --variable=modulebindir speech-dispatcher 2>/dev/null || echo /usr/lib/speech-dispatcher-modules)
CONF_DIR ?= /etc/speech-dispatcher/modules

# In its own repository the engine is beside this file.
ROOT := $(if $(wildcard engine/kt.c),.,..)
LIBC := $(if $(wildcard engine/kt.c),lib,../c)
SRCS = sd_kanti.c sonic/sonic.c $(LIBC)/src/kanti_lib.c $(ROOT)/engine/kt.c $(ROOT)/engine/g2p.c
CFLAGS_KANTI = -O3 -std=c99 -ffp-contract=off -I$(LIBC)/include -I$(ROOT)/engine -Isonic '-DKT_WEIGHTS="kt_weights.h"'

.PHONY: all test install clean

all: sd_kanti

sd_kanti: $(SRCS)
	$(CC) $(CFLAGS) $(CFLAGS_KANTI) $(SRCS) $(LDFLAGS) -lm -lpthread -o $@

test: sd_kanti
	python3 test/test_sd_kanti.py ./sd_kanti $(ROOT)/test/sentences.txt $(ROOT)/test/expected.txt

install: sd_kanti
	install -d "$(DESTDIR)$(MODULE_DIR)" "$(DESTDIR)$(CONF_DIR)"
	install -m 755 sd_kanti "$(DESTDIR)$(MODULE_DIR)/sd_kanti"
	install -m 644 kanti.conf "$(DESTDIR)$(CONF_DIR)/kanti.conf"

clean:
	rm -f sd_kanti
