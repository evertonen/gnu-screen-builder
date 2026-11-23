CENGINE ?= podman
CNAME := gnu-screen-builder

.PHONY: help
help: ## Show this help message
	@grep -E '^[a-zA-Z0-9_-]+:.*##' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "%-20s %s\n", $$1, $$2}'

.PHONY: container
container: Containerfile ## Create the container image for building the project
	$(CENGINE) build -t $(CNAME) -f Containerfile .

.PHONY: enter-container
enter-container: container ## Enter the shell of a temporary builder instance sharing this directory
	$(CENGINE) run -it --rm -v `pwd`:/work --name $(CNAME) $(CNAME)

.PHONY: build
build: container ## Build for the native host arch using a temporary builder instance sharing this directory
	$(CENGINE) run -it --rm -v `pwd`:/work --name $(CNAME) $(CNAME) make -f container.mk $@

.PHONY: _build-for-%
_build-for-%: container
	$(CENGINE) run -it --rm -v `pwd`:/work --name $(CNAME) $(CNAME) make -f container.mk build-for-$*

.PHONY: build-for-amd64
build-for-amd64: _build-for-amd64 ## Build for amd64 using a temporary builder instance sharing this directory

.PHONY: build-for-arm64
build-for-arm64: _build-for-arm64 ## Build for arm64, same idea as above

.PHONY: build-for-riscv64
build-for-riscv64: _build-for-riscv64 ## Build for riscv64, same idea as above

.PHONY: build-for-all
build-for-all: ## Build for all these archs listed above sequentially, outputting an install package for each
	-$(MAKE) clean
	$(MAKE) build-for-amd64
	$(MAKE) -f container.mk clean-keep-pkgs
	$(MAKE) build-for-arm64
	$(MAKE) -f container.mk clean-keep-pkgs
	$(MAKE) build-for-riscv64

.PHONY: clean-keep-pkgs
clean-keep-pkgs: container ## Clean up the build generated files but the final install packages
	$(MAKE) -f container.mk clean-keep-pkgs

.PHONY: clean
clean: container ## Clean up all build generated files, including the final install packages
	$(MAKE) -f container.mk clean

.PHONY: remove-container
remove-container: ## Remove the container image from the host system
	$(CENGINE) rmi $(CNAME)

