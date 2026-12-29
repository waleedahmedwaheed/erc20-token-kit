# ERC-20 Token Kit

Foundry starter for launching an ERC-20 token with a max supply, owner minting, and holder burns.

## Features

- OpenZeppelin ERC-20, burnable extension, and ownership
- Initial mint plus capped owner mint
- Foundry tests for supply, mint, and burn
- Deploy script for local or testnet broadcasts

## Setup

```bash
git clone https://github.com/waleedahmedwaheed/erc20-token-kit.git
cd erc20-token-kit
forge install foundry-rs/forge-std --no-commit
forge install OpenZeppelin/openzeppelin-contracts --no-commit
forge test
```

## Deploy

```bash
forge script script/DeployProjectToken.s.sol --rpc-url <RPC_URL> --broadcast
```

## License

MIT
