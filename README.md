# Web3 stack — Termux (Android, aarch64)

Everything lives under `~/web3stack`. Foundry runs inside the Debian proot
rootfs (`proot-distro login debian`) because Foundry ships glibc binaries and
Termux is bionic; the `forge`/`cast`/`anvil`/`chisel` wrappers in `~/bin`
handle that transparently.

## Layout

    ~/web3stack/contracts   Foundry project (src/, test/, lib/forge-std)
    ~/web3stack/app         viem + wagmi + @solana/web3.js + @mysten/sui
    ~/bin/{forge,cast,anvil,chisel}   Termux-side wrappers -> Debian proot

## Commands (from any Termux shell)

    forge build            compile
    forge test             run tests + fuzz (4 passing in test/Counter.t.sol)
    anvil                  local EVM chain on 127.0.0.1:8545
    cast block-number --rpc-url http://127.0.0.1:8545
    cd ~/web3stack/app && node read.mjs        # viem read against anvil
    cd ~/web3stack/app && node multichain.mjs  # EVM + Solana + Sui smoke test

## Verified working (2026-12-24)

- forge 1.11.0, cast 1.11.0, anvil 1.11.0, solc 0.8.39 (auto-downloaded)
- forge test: 4 passed incl. 256-run fuzz
- deploy + increment + cast call on anvil: counter read back as 1
- viem read of deployed contract: block 2, counter 1, owner = anvil acct 0
- mainnet RPC block read via viem: ok
- Solana devnet slot via @solana/web3.js: ok
- Sui testnet chain id via @mysten/sui/grpc: ok

## Known gap

Solana CLI (agave) has no aarch64 Linux binary — installer 404s on arm64.
`anchor` is likewise x86_64-only. Solana dApp work here is JS-SDK only
(@solana/web3.js). Building the CLI from source would need a long Rust build.

## Notes

- Default anvil key (test only): 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
- All Foundry state is in the Debian rootfs at /root/.foundry; it persists.
- Add more deps: `cd ~/web3stack/app && npm install <pkg>` (Node 24 in Termux).
