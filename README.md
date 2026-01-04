# MaduroNft

Overview

MaduroNft is a minimal, production-minded ERC‑721 (NFT) implementation built with Foundry and OpenZeppelin. The contract follows modern best practices for permissioning, metadata handling, and gas-efficiency, and is intended as a clean starting point for collectible NFT projects.

Contract summary

- Contract name: `MaduroNft`
- Token name: `MaduroNft`
- Token symbol: `MADURO`
- Inherits: `ERC721`, `ERC721URIStorage`, `Ownable`
- Minting: `safeMint(address to, string calldata tokenURI)` — restricted to owner
- Token ID scheme: Auto-incrementing (`_nextTokenId`, starts at `1`)
- Solidity: `pragma solidity ^0.8.24`

Deployed instance

- Network: **Base Sepolia** (chain id: `84532`)
- RPC / public node: `https://sepolia.base.org`
- Deployed contract address: `REPLACE_WITH_DEPLOYED_ADDRESS`

If you have already deployed the contract, replace the placeholder above with the actual address and include an explorer link (e.g. Basescan). Example Basescan link format:

```
https://base-sepolia.basescan.org/address/<CONTRACT_ADDRESS>
```

Repository structure

- `src/` — Solidity source files (main contract: `src/MaduroNft.sol`)
- `test/` — Foundry unit tests (`test/MaduroNft.t.sol`)
- `script/` — Deployment scripts (`script/DeployMaduroNft.s.sol`)
- `docs/` — supplementary documentation and guides (`docs/SETUP.md`)
- `foundry.toml`, `remappings.txt` — Foundry configuration and dependency remappings

Getting started

1. Install Foundry:

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

2. Install dependencies:

```bash
forge install OpenZeppelin/openzeppelin-contracts
forge install foundry-rs/forge-std
```

3. Build and run tests:

```bash
forge build
forge test -vv
```

4. Run the deploy script (dry-run or broadcast):

Dry run (local / forked RPC):
```bash
forge script script/DeployMaduroNft.s.sol:DeployMaduroNft --rpc-url <RPC> --private-key <KEY>
```
Broadcast to Base Sepolia (example):
```bash
export PRIVATE_KEY=0x...
export BASE_SEPOLIA_RPC_URL=https://sepolia.base.org
export ETHERSCAN_API_KEY=...
forge script script/DeployMaduroNft.s.sol:DeployMaduroNft \
  --rpc-url $BASE_SEPOLIA_RPC_URL \
  --private-key $PRIVATE_KEY \
  --broadcast \
  --verify \
  --etherscan-api-key $ETHERSCAN_API_KEY \
  --chain-id 84532
```

Verification

If automatic verification does not succeed, verify manually using:

```bash
forge verify-contract --chain-id 84532 --etherscan-api-key $ETHERSCAN_API_KEY <DEPLOYED_ADDRESS> src/MaduroNft.sol:MaduroNft
```

Testing guidance

- Unit tests are included in `test/` and cover owner permissions, token minting, tokenURI behavior, and token ID progression.
- Use `forge test -vv` to run the complete suite.

Security and operational guidance

- Ownership: For production, manage the owner key with a multisig or governance process.
- Metadata: Prefer immutable storage (IPFS, Arweave). Avoid hosting mutable metadata on centralized endpoints without clear upgrade paths.
- Upgrades: This contract is intentionally non-upgradeable; consider upgrade patterns only with a secure, audited proxy solution.
- Audits: Always obtain a security review and third-party audit before mainnet deployment.

Contributing

Contributions are welcome. For substantial changes, open an issue to discuss the design before submitting a pull request.

License

MIT
