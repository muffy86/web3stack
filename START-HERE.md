# START HERE — plain English, no jargon

You do not need to remember anything. Every time you open Termux, the first
thing on screen is a 5-line card telling you what to type.

If you forget everything else: type

    web3

That prints the card and checks that every piece of the stack is alive.

## What is on this device now

- `forge`, `cast`, `anvil`, `chisel` — smart-contract tools (Foundry 1.11.0)
- `sui` — Sui CLI 1.86.1
- `solana` + `solana-keygen` — Solana CLI 4.5.2, built from source (no aarch64 release exists)
- `~/web3stack/` — the project: contracts, tests, scripts, app
- `~/web3stack/app` — viem, wagmi, @solana/web3.js, @mysten/sui
- GitHub: https://github.com/muffy86/web3stack (everything is saved there)

## The only three things you might ever want

1. Check everything is alive:      `web3`
2. Run the contract tests:         `forge test`
3. Start the fake local chain:     `anvil`   (leave it running, open a second
                                              terminal for anything else)

## If something breaks

The full manual is ~/web3stack/README.md. The same text is on GitHub.
Nothing expires. Nothing needs renewing. The Debian proot that holds Foundry
and Sui is a normal installed container — it does not vanish.

## If you ever lose the phone

On the new phone: install Termux, then `git clone` the repo above and run the
commands in README.md. Everything else is reproducible from it.
