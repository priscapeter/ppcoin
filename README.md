# PPCoin

A SIP-010 compliant fungible token smart contract built on the Stacks blockchain using Clarity.

## Overview

PPCoin (PPC) is a fungible token that implements the [SIP-010 Fungible Token Standard](https://github.com/stacksgov/sips/blob/main/sips/sip-010/sip-010-fungible-token-standard.md). This standard ensures interoperability with wallets, exchanges, and other smart contracts in the Stacks ecosystem.

## Features

- ✅ **SIP-010 Compliant**: Fully implements the SIP-010 fungible token standard
- ✅ **Transfer**: Send tokens between accounts with optional memo
- ✅ **Mint**: Contract owner can mint new tokens
- ✅ **Burn**: Token holders can burn their own tokens
- ✅ **Token Metadata**: Configurable name, symbol, decimals, and URI
- ✅ **Read-Only Functions**: Query balances, total supply, and token info

## Token Details

- **Name**: PPCoin
- **Symbol**: PPC
- **Decimals**: 6
- **Initial Supply**: 1,000,000 PPC (1,000,000,000,000 micro-units)

## Smart Contract Functions

### SIP-010 Standard Functions

#### `transfer`
```clarity
(transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
```
Transfer tokens from sender to recipient. Only the token owner or contract caller can initiate transfers.

#### `get-name`
```clarity
(get-name)
```
Returns the token name.

#### `get-symbol`
```clarity
(get-symbol)
```
Returns the token symbol.

#### `get-decimals`
```clarity
(get-decimals)
```
Returns the number of decimals.

#### `get-balance`
```clarity
(get-balance (account principal))
```
Returns the token balance of the specified account.

#### `get-total-supply`
```clarity
(get-total-supply)
```
Returns the total supply of tokens.

#### `get-token-uri`
```clarity
(get-token-uri)
```
Returns the token URI (optional metadata).

### Administrative Functions

#### `mint`
```clarity
(mint (amount uint) (recipient principal))
```
Mint new tokens to a recipient address. **Only callable by contract owner.**

#### `burn`
```clarity
(burn (amount uint))
```
Burn tokens from the caller's balance.

#### `set-token-uri`
```clarity
(set-token-uri (new-uri (optional (string-utf8 256))))
```
Set or update the token URI. **Only callable by contract owner.**

## Error Codes

- `u100`: Owner only - Function can only be called by contract owner
- `u101`: Not token owner - Sender is not the token owner
- `u102`: Insufficient balance - Not enough tokens in account
- `u103`: Invalid amount - Amount must be greater than 0

## Development

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Clarity smart contract development tool

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/ppcoin.git
cd ppcoin
```

2. Install dependencies:
```bash
npm install
```

### Testing

Run the contract syntax check:
```bash
clarinet check
```

Run the test suite:
```bash
clarinet test
```

### Local Development

Start a local Clarinet console:
```bash
clarinet console
```

Deploy to devnet:
```bash
clarinet integrate
```

## Deployment

### Testnet

Deploy to Stacks testnet:
```bash
clarinet deploy --testnet
```

### Mainnet

Deploy to Stacks mainnet:
```bash
clarinet deploy --mainnet
```

## Usage Examples

### Transfer Tokens

```clarity
;; Transfer 100 PPC from tx-sender to recipient
(contract-call? .ppcoin transfer u100000000 tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM none)
```

### Check Balance

```clarity
;; Get balance of an address
(contract-call? .ppcoin get-balance 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
```

### Mint Tokens (Owner Only)

```clarity
;; Mint 1000 PPC to recipient
(contract-call? .ppcoin mint u1000000000 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
```

### Burn Tokens

```clarity
;; Burn 50 PPC from your balance
(contract-call? .ppcoin burn u50000000)
```

## Security Considerations

- The contract owner has privileged access to mint tokens and set token URI
- Users can only transfer tokens they own or are authorized to transfer
- All administrative functions check for contract owner permission
- Amount validation ensures no zero-value transfers
- Burn function only allows users to burn their own tokens

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Resources

- [Stacks Documentation](https://docs.stacks.co/)
- [Clarity Language Reference](https://docs.stacks.co/clarity/)
- [SIP-010 Standard](https://github.com/stacksgov/sips/blob/main/sips/sip-010/sip-010-fungible-token-standard.md)
- [Clarinet Documentation](https://docs.hiro.so/clarinet/)

## Support

For questions and support, please open an issue in the GitHub repository.
