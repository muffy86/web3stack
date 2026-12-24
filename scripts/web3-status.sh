#!/data/data/com.termux/files/usr/bin/bash
# web3-status: one-glance health of the whole local web3 stack.
export PATH="$HOME/bin:$PATH"
echo "== tool versions"
for t in forge cast anvil chisel cui sui; do :; done
printf 'forge   %s\n' "$(forge --version 2>/dev/null | head -1 | sed 's/forge Version: //')"
printf 'cast    %s\n' "$(cast --version 2>/dev/null | head -1 | sed 's/cast Version: //')"
printf 'anvil   %s\n' "$(anvil --version 2>/dev/null | head -1 | sed 's/anvil Version: //')"
printf 'sui     %s\n' "$(sui --version 2>/dev/null | head -1)"
printf 'solana  %s\n' "$(solana --version 2>/dev/null | head -1 || echo 'not built yet')"
echo "== local chain (anvil)"
if curl -s -m 3 -X POST http://127.0.0.1:8545 -H 'Content-Type: application/json' \
   -d '{"jsonrpc":"2.0","id":1,"method":"eth_blockNumber","params":[]}' | grep -q result; then
  echo "anvil    UP  block=$(cast block-number --rpc-url http://127.0.0.1:8545 2>/dev/null)"
else
  echo "anvil    DOWN (run: anvil &)"
fi
echo "== live chains"
cd "$HOME/web3stack/app" && node multichain.mjs 2>/dev/null | sed 's/^/  /'
