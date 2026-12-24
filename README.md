# Web3 stack — Termux (Android, aarch64)

Everything lives under `~/web3stack`. Foundry and Sui run inside the Debian
proot rootfs (`proot-distro login debian`) because those tools ship glibc
binaries and Termux is bionic; the wrappers in `~/bin` handle that transparently.

## Layout

    ~/web3stack/contracts   Foundry project (src/, test/, lib/forge-std)
    ~/web3stack/app         viem + wagmi + @solana/web3.js + @mysten/sui
    ~/web3stack/scripts     web3-status.sh
    ~/bin/{forge,cast,anvil,chisel,sui}   Termux-side wrappers -> Debian proot
    ~/bin/web3-status       symlink to scripts/web3-status.sh

## Commands (from any Termux shell)

    web3-status            one-glance health of the whole stack
    forge build            compile
    forge test             run tests + fuzz (4 passing in test/Counter.t.sol)
    anvil                  local EVM chain on 127.0.0.1:8545
    cast block-number --rpc-url http://127.0.0.1:8545
    sui --version          Sui CLI 1.86.1 (aarch64 binary in Debian proot)
    cd ~/web3stack/app && node read.mjs        # viem read against anvil
    cd ~/web3stack/app && node multichain.mjs  # EVM + Solana + Sui smoke test

## Repo

https://github.com/muffy86/web3stack — pushed and versioned.
Push with: `unset GITHUB_TOKEN; git push` (the old GITHUB_TOKEN in .bashrc was
expired and has been commented out; gh auth handles Git now).

## Verified working (2026-12-24)

- forge 1.11.0, cast 1.11.0, anvil 1.11.0, solc 0.8.39 (auto-downloaded)
- forge test: 4 passed incl. 256-run fuzz
- deploy + increment + cast call on anvil: counter read back as 1
- viem read of deployed contract: block 2, counter 1, owner = anvil acct 0
- mainnet RPC block read via viem: ok
- Solana devnet slot via @solana/web3.js: ok
- Sui testnet chain id via @mysten/sui/grpc: ok
- Sui CLI 1.86.1 (aarch64 prebuilt) running in Debian proot

## Solana (built from source)

Agave publishes no aarch64 Linux binary, so v4.5.2 was compiled in the Debian
proot at /root/agave. Installed to /root/.local/bin: solana, solana-keygen
(+ test-validator building). CLI set to devnet, keypair at
/root/.config/solana/id.json. Wrappers: ~/bin/solana, ~/bin/solana-keygen.
Anchor CLI is x64-only; not installed.

## Notes

- Default anvil key (test only): 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
- Foundry state lives in the Debian rootfs at /root/.foundry; it persists.
- Add more deps: `cd ~/web3stack/app && npm install <pkg>` (Node 24 in Termux).
