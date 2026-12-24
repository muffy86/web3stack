// Reads the Counter contract on the local anvil chain using viem.
// Run: node read.mjs
import { createPublicClient, http, formatUnits } from 'viem'
import { hardhat } from 'viem/chains'

const ADDRESS = '0x5FbDB2315678afecb367f032d93F642f64180aa3'

const abi = [
  { name: 'number', type: 'function', stateMutability: 'view', inputs: [], outputs: [{ type: 'uint256' }] },
  { name: 'owner', type: 'function', stateMutability: 'view', inputs: [], outputs: [{ type: 'address' }] },
]

const client = createPublicClient({ chain: hardhat, transport: http('http://127.0.0.1:8545') })

const block = await client.getBlockNumber()
const number = await client.readContract({ address: ADDRESS, abi, functionName: 'number' })
const owner = await client.readContract({ address: ADDRESS, abi, functionName: 'owner' })

console.log('chain block :', block)
console.log('counter     :', number.toString())
console.log('owner       :', owner)
