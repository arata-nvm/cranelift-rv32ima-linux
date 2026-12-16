# Rust on noMMU Linux (RV32IMA) via Cranelift

Runs a `no_std` Rust program as `/init` on noMMU Linux (RV32IMA) in QEMU using the Cranelift backend.

## Prerequisites

- **Host**: macOS / arm64
- **Tools**: `rustup`, `docker`, `qemu-system-riscv32`, and `git`

## Setup & Usage

```bash
git clone --recurse-submodules --depth 1 https://github.com/arata-nvm/cranelift-rv32ima-linux
cd cranelift-rv32-linux
make run
# (Ctrl-A X to quit)
```
