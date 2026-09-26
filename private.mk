DIR_SRC := screen/screen-5.0.2
DIR_STAGE_ROOT := $(CURDIR)/stage-root
VERSION := 5.0.2-evertonen1

.PHONY: nothing
nothing:

$(DIR_SRC)/configure:
	cd $(DIR_SRC) && autoreconf --install

$(DIR_SRC)/Makefile: $(DIR_SRC)/configure
	cd $(DIR_SRC) && ./configure --prefix=/

.PHONY: build
build: $(DIR_SRC)/Makefile
	$(MAKE) -C $(DIR_SRC)
	$(MAKE) -C $(DIR_SRC) check
	$(MAKE) -C $(DIR_SRC) docs
	mkdir -p $(DIR_STAGE_ROOT)
	$(MAKE) -C $(DIR_SRC) install DESTDIR=$(DIR_STAGE_ROOT)
	chmod 755 $(DIR_STAGE_ROOT)/bin/screen
	mkdir -p $(DIR_STAGE_ROOT)/usr/share/doc/screen
	cp $(DIR_SRC)/COPYING $(DIR_STAGE_ROOT)/usr/share/doc/screen/copyright
	fpm -s dir -t deb -f -C $(DIR_STAGE_ROOT) -n screen -v $(VERSION) \
		--description "GNU screen with experimental modifications" \
		--maintainer evertonen \
		--url "https://github.com/evertonen/screen-builder" \
		--license "GPL-3.0-or-later" \
		--depends libcap-ng0 \
		--depends libaudit1 \
		--depends libpam0g \
		--depends libtinfo6 \
		--conflicts screen \
		--provides screen \
		/=/usr/

.PHONY: clean
clean:
	$(RM) *.deb
	$(RM) -r $(DIR_STAGE_ROOT)
	$(MAKE) -C $(DIR_SRC)/doc clean
	$(MAKE) -C $(DIR_SRC) distclean

