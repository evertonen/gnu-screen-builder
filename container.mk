# targets to run inside the container

UPSTREAM_VER := 5.0.2
THIS_RELEASE_REV := 1
THIS_PKG_REV := 1
VERSION := $(UPSTREAM_VER)+evertonen$(THIS_RELEASE_REV)-$(THIS_PKG_REV)

DIR_SRC := screen/current
DIR_STAGE_ROOT := $(CURDIR)/stage-root
CC := gcc
ARCH := $(shell dpkg --print-architecture)

ifneq "$(shell readlink $(DIR_SRC))" "screen-$(UPSTREAM_VER)"
$(error $(DIR_SRC) is not pointing to 'screen-$(UPSTREAM_VER)' as expected. The revision numbers may need to be revised as well)
endif

.PHONY: nothing
nothing:

$(DIR_SRC)/configure:
	cd $(DIR_SRC) && autoreconf --install

$(DIR_SRC)/Makefile: $(DIR_SRC)/configure
	cd $(DIR_SRC) && ./configure --prefix=/ --host=$(shell $(CC) -dumpmachine) --build=$(shell gcc -dumpmachine) CC=$(CC)

.PHONY: build
build: $(DIR_SRC)/Makefile
	$(MAKE) -C $(DIR_SRC)
	if [ "$(ARCH)" = "$(shell dpkg --print-architecture)" ]; then \
		$(MAKE) -C $(DIR_SRC) check; \
	else \
		echo "Skipping tests for non-native architecture $(ARCH)"; \
	fi
	$(MAKE) -C $(DIR_SRC) docs
	mkdir -p $(DIR_STAGE_ROOT)
	$(MAKE) -C $(DIR_SRC) install DESTDIR=$(DIR_STAGE_ROOT)
	chmod 755 $(DIR_STAGE_ROOT)/bin/screen
	mkdir -p $(DIR_STAGE_ROOT)/share/doc/screen
	cp $(DIR_SRC)/COPYING $(DIR_STAGE_ROOT)/share/doc/screen/copyright
	fpm -s dir -t deb -f -C $(DIR_STAGE_ROOT) -n screen -v $(VERSION) \
		--description "GNU screen with experimental modifications" \
		--maintainer evertonen \
		--url "https://github.com/evertonen/gnu-screen-builder" \
		--license "GPL-3.0-or-later" \
		--depends libcap-ng0 \
		--depends libaudit1 \
		--depends libpam0g \
		--depends libtinfo6 \
		--conflicts screen \
		--provides screen \
		--architecture $(ARCH) \
		/=/usr/

.PHONY: build-for-amd64
build-for-amd64: ARCH := amd64
build-for-amd64: CC := x86_64-linux-gnu-gcc
build-for-amd64: build

.PHONY: build-for-arm64
build-for-arm64: ARCH := arm64
build-for-arm64: CC := aarch64-linux-gnu-gcc
build-for-arm64: build

.PHONY: build-for-riscv64
build-for-riscv64: ARCH := riscv64
build-for-riscv64: CC := riscv64-linux-gnu-gcc
build-for-riscv64: build

.PHONY: clean-keep-pkgs
clean-keep-pkgs:
	$(RM) -r $(DIR_STAGE_ROOT)
	-$(MAKE) -C $(DIR_SRC)/doc clean
	-$(MAKE) -C $(DIR_SRC) distclean

.PHONY: clean
clean: clean-keep-pkgs
	$(RM) *.deb

