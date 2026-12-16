KERNEL_VERSION := 6.12.60
TRIPLE         := riscv32im-unknown-none-elf
BUILD          := build
INIT           := target/$(TRIPLE)/release/init
CG_CLIF        := rustc_codegen_cranelift
BACKEND        := target/release/librustc_codegen_cranelift.dylib
INIT_SRC       := $(shell find init -type f)
BUILDER_IMAGE  := rv32-kernel-builder
VOLUME         := rv32-kernel-src
DOCKER         := docker

.PHONY: run hex clean FORCE

run: $(BUILD)/Image
	qemu-system-riscv32 -M virt -nographic -bios none \
	  -cpu rv32i,m=true,a=true,u=true,zicsr=true,zifencei=true \
	  -kernel $<

hex: $(BUILD)/linux.hex
$(BUILD)/linux.hex: $(BUILD)/Image
	xxd -p -c1 $< > $@

# The kernel tree lives in a volume because its case-colliding file names break on a macOS bind mount.
$(BUILD)/Image: kernel/Dockerfile kernel/build.sh kernel/rv32-nommu.config kernel/rv32-nommu.dts kernel/initramfs.list $(BUILD)/init
	$(DOCKER) build -q -t $(BUILDER_IMAGE) kernel
	$(DOCKER) run --rm -v $(VOLUME):/src -v $(CURDIR)/kernel:/kernel:ro -v $(CURDIR)/$(BUILD):/out \
	  $(BUILDER_IMAGE) /kernel/build.sh $(KERNEL_VERSION) /kernel/rv32-nommu.config /out

$(BUILD)/init: $(INIT) | $(BUILD)
	cp $< $@

$(BUILD):
	mkdir -p $@

# cargo does not notice a rebuilt backend, so init is cleaned whenever the backend changed.
$(INIT): $(BACKEND) $(INIT_SRC)
	cd init && \
	  rustup toolchain install && \
	  cargo clean -p init --release --target $(TRIPLE) && \
	  cargo build --release --target $(TRIPLE)

$(BACKEND): FORCE
	cd $(CG_CLIF) && rustup toolchain install && cargo build --release

clean:
	rm -rf target $(BUILD)

FORCE:
