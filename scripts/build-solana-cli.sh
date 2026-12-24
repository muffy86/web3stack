#!/usr/bin/env bash
# build-solana-cli.sh — reproduce the Solana CLI/source build on aarch64 Termux.
# Agave ships no aarch64 Linux binary, so this compiles v4.5.2 in the Debian proot.
# Run from Termux:  bash ~/web3stack/scripts/build-solana-cli.sh
set -euo pipefail

P() { proot-distro login debian --shared-tmp -- "$@"; }

P apt-get update -qq
P apt-get install -y -qq build-essential pkg-config libssl-dev libudev-dev \
  libclang-dev clang protobuf-compiler git curl bzip2
P bash -lc '[ -x /root/.cargo/bin/rustc ] || (curl -fsSL https://sh.rustup.rs -o /tmp/r.sh && sh /tmp/r.sh -y --profile minimal)'
P bash -lc 'cd /root && [ -d agave ] || git clone --depth 1 --branch v4.5.2 https://github.com/anza-xyz/agave.git'

# NOTE: Termux env vars leak into proot and make bindgen pick Termux headers.
# Use env -i + explicit BINDGEN include args or librocksdb-sys fails with
# "Unversioned target triples are not supported".
P env -i HOME=/root TERM=linux \
  PATH=/root/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
  LIBCLANG_PATH=/usr/lib/llvm-19/lib \
  BINDGEN_EXTRA_CLANG_ARGS="--target=aarch64-unknown-linux-gnu -isystem /usr/include/aarch64-linux-gnu -isystem /usr/include -isystem /usr/include/c++/14 -isystem /usr/include/aarch64-linux-gnu/c++/14" \
  bash -lc 'cd /root/agave && CARGO_BUILD_JOBS=4 cargo build --release -p solana-cli -p solana-keygen -p solana-test-validator'
P bash -lc 'mkdir -p /root/.local/bin && cp -f /root/agave/target/release/{solana,solana-keygen,solana-test-validator} /root/.local/bin/'
echo "done — wrappers in ~/bin: solana, solana-keygen, solana-test-validator"
