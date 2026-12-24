// Multi-chain smoke test: EVM (local anvil + public RPC), Solana devnet, Sui testnet.
// Run: node multichain.mjs
import { createPublicClient, http } from 'viem'
import { mainnet, hardhat } from 'viem/chains'
import { Connection } from '@solana/web3.js'
import { SuiGrpcClient } from '@mysten/sui/grpc'

async function evm() {
  const local = createPublicClient({ chain: hardhat, transport: http('http://127.0.0.1:8545') })
  console.log('EVM local anvil block:', await local.getBlockNumber())
  try {
    const remote = createPublicClient({ chain: mainnet, transport: http() })
    console.log('EVM ethereum mainnet block:', await remote.getBlockNumber())
  } catch (e) { console.log('EVM mainnet RPC unavailable:', e.shortMessage ?? e.message) }
}

async function solana() {
  try {
    const conn = new Connection('https://api.devnet.solana.com', 'confirmed')
    console.log('Solana devnet slot:', await conn.getSlot())
  } catch (e) { console.log('Solana devnet unavailable:', e.message) }
}

async function sui() {
  try {
    const client = new SuiGrpcClient({ network: 'testnet', baseUrl: 'https://fullnode.testnet.sui.io:443' })
    const latest = await client.core.getChainIdentifier?.()
    const cp = await client.core.getCheckpoint?.({ checkpointId: null })
    console.log('Sui testnet chain id:', latest, 'checkpoint:', cp ?? 'n/a')
  } catch (e) { console.log('Sui testnet unavailable:', e.message) }
}

await evm()
await solana()
await sui()
