DIR_SRC := screen/current
DIR_INSTALL := $(CURDIR)/install-root

.PHONY: nothing
nothing:

$(DIR_SRC)/Makefile:
	cd $(DIR_SRC) && ./configure --prefix=/

.PHONY: build
build: $(DIR_SRC)/Makefile
	$(MAKE) -C $(DIR_SRC)
	$(MAKE) -C $(DIR_SRC) check
	$(MAKE) -C $(DIR_SRC) docs
	mkdir -p $(DIR_INSTALL)
	$(MAKE) -C $(DIR_SRC) install DESTDIR=$(DIR_INSTALL)
	chmod 755 $(DIR_INSTALL)/bin/screen

.PHONY: clean
clean:
	$(RM) -r $(DIR_INSTALL)
	$(MAKE) -C $(DIR_SRC)/doc clean
	$(MAKE) -C $(DIR_SRC) distclean

