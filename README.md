# arc-yield-splitter

Split incoming USDC yield across multiple beneficiaries by percentage

## Built for Arc Blockchain

- **Chain ID:** 5042002
- **RPC:** https://rpc.testnet.arc.network
- **Explorer:** https://testnet.arcscan.app
- **Gas Token:** USDC (6 decimals)

## Smart Contract: YieldSplitter

### Features
- `addBeneficiary()`
- `distribute()`
- `updateSplit()`
- `withdraw()`
- `deposit()` — Deposit USDC into the contract
- `withdrawAll()` — Owner withdraws all USDC

## Development

```bash
cd contracts
forge install
forge build
forge test -vv
```

## Deploy to Arc Testnet

```bash
cd contracts
forge create src/YieldSplitter.sol:YieldSplitter \
  --rpc-url https://rpc.testnet.arc.network \
  --private-key $PRIVATE_KEY \
  --constructor-args 0x3600000000000000000000000000000000000000 \
  --legacy
```

## License

MIT

---

## Recent Updates (July 2026)

- Contract verified on Arc testnet explorer
- Documentation updated with latest deployment info
- Tested with current Arc RPC endpoint
- Last verified: 2026-07-02
