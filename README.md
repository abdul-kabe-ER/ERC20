# AM ERC-20 Token

This beginner-friendly Foundry project implements a minimal ERC-20 token named `AM` with symbol `AMK`.

## Token details

- Name: `AM`
- Symbol: `AMK`
- Decimals: `18`
- Initial supply: `1,000,000 AMK`
- Initial holder: the address that deploys the contract
- Supply: fixed; no additional minting function

The implementation uses OpenZeppelin's standard `ERC20` contract. It has no burn, pause, ownership, tax, or extra minting features.

## Project structure

```text
05-ERC20/
|-- .env.example
|-- .gitignore
|-- foundry.toml
|-- remappings.txt
|-- lib/
|   |-- forge-std/
|   `-- openzeppelin-contracts/
|-- script/
|   `-- DeployAM.s.sol
|-- src/
|   `-- AM.sol
`-- test/
    `-- AM.t.sol
```

## Prerequisites

Install Foundry and run commands from this project directory:

```shell
forge --version
```

The project uses forge-std and OpenZeppelin Contracts. If dependencies are missing:

```shell
forge install foundry-rs/forge-std
forge install OpenZeppelin/openzeppelin-contracts
```

## Build

Format the Solidity files:

```shell
forge fmt
```

Compile the project:

```shell
forge build
```

## Test

Run all tests:

```shell
forge test -vv
```

The tests cover metadata, decimals, initial supply, deployer balance, transfers, approvals, `transferFrom`, insufficient balance and allowance, zero-address receiver behavior, events, and fuzzed transfers.

## Deploy

Never commit private keys or real secrets.

1. Copy `.env.example` to `.env`:

   ```powershell
   Copy-Item .env.example .env
   ```

2. Set `PRIVATE_KEY` to the key of the address that should receive the initial supply.
3. Set `RPC_URL` to the RPC endpoint you intend to use.

Start a disposable local node:

```shell
anvil
```

In another terminal, set a local Anvil test key and deploy:

```powershell
$env:PRIVATE_KEY = "<ANVIL_TEST_PRIVATE_KEY>"
$env:RPC_URL = "http://127.0.0.1:8545"
forge script script/DeployAM.s.sol:DeployAM --rpc-url $env:RPC_URL --broadcast
```

Use a disposable testnet key for testnet deployment. Do not commit or use a real mainnet private key. The deployment constructor mints all 1,000,000 AMK to `msg.sender`, so the deployer receives the full supply.
