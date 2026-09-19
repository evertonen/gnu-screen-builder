CENGINE ?= podman
DIR_SRC := screen/current
DIR_INSTALL := $(CURDIR)/install-root

.PHONY: help
help:
	@echo "The target names are self-explanatory. Check them out."

.PHONY: container
container: Containerfile
	$(CENGINE) build -t gnu-screen-builder -f Containerfile .

.PHONY: enter-container
enter-container: container
	$(CENGINE) run -it --rm -v `pwd`:/work --name gnu-screen-builder gnu-screen-builder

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

.PHONY: build-with-container
build-with-container: container
	$(CENGINE) run -it --rm -v `pwd`:/work --name gnu-screen-builder gnu-screen-builder make build

.PHONY: clean
clean:
	$(RM) -r $(DIR_INSTALL)
	$(MAKE) -C $(DIR_SRC)/doc clean
	$(MAKE) -C $(DIR_SRC) distclean

.PHONY: clean-with-container
clean-with-container: container
	$(CENGINE) run -it --rm -v `pwd`:/work --name gnu-screen-builder gnu-screen-builder make clean

