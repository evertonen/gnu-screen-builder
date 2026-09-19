CENGINE ?= podman
CNAME := gnu-screen-builder

.PHONY: help
help:
	@echo "The target names are self-explanatory."

.PHONY: container
container: Containerfile
	$(CENGINE) build -t $(CNAME) -f Containerfile .

.PHONY: enter-container
enter-container: container
	$(CENGINE) run -it --rm -v `pwd`:/work --name $(CNAME) $(CNAME)

.PHONY: build
build: container
	$(CENGINE) run -it --rm -v `pwd`:/work --name $(CNAME) $(CNAME) make -f private.mk build

.PHONY: clean
clean: container
	$(CENGINE) run -it --rm -v `pwd`:/work --name $(CNAME) $(CNAME) make -f private.mk clean

