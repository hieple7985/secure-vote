# SecureVote - Move Smart Contracts

Sui Move smart contracts for the SecureVote decentralized voting platform.

## 📁 Contract Structure

```
sources/
├── election.move    # Election management (create, publish, close)
├── voter.move       # Voter registration and verification
├── ballot.move      # Vote casting and storage
└── tally.move       # Vote counting and results
```

## 🔧 Prerequisites

Install Sui CLI:
```bash
cargo install --locked --git https://github.com/MystenLabs/sui.git --branch testnet sui
```

Verify installation:
```bash
sui --version
```

## 🚀 Build & Deploy

### 1. Build Contracts
```bash
sui move build
```

### 2. Run Tests
```bash
sui move test
```

### 3. Deploy to Testnet
```bash
# Connect to testnet
sui client switch --env testnet

# Publish package
sui client publish --gas-budget 100000000
```

Save the package ID from the output for frontend integration.

## 📝 Contract Modules

### `election.move`
Manages election lifecycle and metadata.

**Key Functions:**
- `create_election()` - Create new election (draft status)
- `add_candidate()` - Add candidates to election
- `publish_election()` - Activate election for voting
- `close_election()` - Close election after end time

**Objects:**
- `Election` - Shared object containing election data
- `Candidate` - Struct for candidate information

### `voter.move`
Handles voter registration with privacy preservation.

**Key Functions:**
- `create_registry()` - Initialize voter registry for election
- `register_voter()` - Register voter with ZK proof
- `mark_as_voted()` - Mark voter as having cast vote

**Objects:**
- `VoterRegistry` - Shared object tracking registered voters
- `VoterProof` - Owned object proving registration

### `ballot.move`
Manages vote casting with encryption.

**Key Functions:**
- `cast_vote()` - Submit encrypted vote to Walrus and record on-chain

**Objects:**
- `Ballot` - Shared object referencing encrypted vote on Walrus

### `tally.move`
Counts votes and publishes results.

**Key Functions:**
- `tally_votes()` - Count votes and determine winner
- `get_results()` - Retrieve election results

**Objects:**
- `TallyResult` - Shared object containing final results
- `CandidateResult` - Struct for per-candidate results

## 🔐 Security Features

1. **Access Control**: Only admin can modify elections
2. **Time Validation**: Votes only accepted during active period
3. **Sybil Resistance**: One vote per registered voter
4. **Privacy**: Voter hash prevents identity linkage
5. **Immutability**: Shared objects ensure transparency

## 📊 Data Flow

```
1. Admin creates Election (draft)
2. Admin adds Candidates
3. Admin publishes Election (active)
4. Voters register with VoterProof
5. Voters cast encrypted Ballots
6. Admin closes Election
7. Admin tallies votes → TallyResult
```

## 🧪 Testing

Run unit tests:
```bash
sui move test
```

Run specific test:
```bash
sui move test test_create_election
```

## 📦 Package Dependencies

- `Sui Framework` - Core Sui functionality
- Standard library modules:
  - `std::string` - String handling
  - `std::vector` - Vector operations
  - `std::hash` - Cryptographic hashing

## 🔗 Integration

After deployment, update frontend with:
- Package ID
- Module names
- Object IDs for shared objects

Example:
```typescript
const PACKAGE_ID = "0x...";
const ELECTION_MODULE = `${PACKAGE_ID}::election`;
```

## 📚 Resources

- [Sui Move Book](https://move-book.com/)
- [Sui Documentation](https://docs.sui.io/)
- [Move Language](https://github.com/move-language/move)

## ⚠️ Important Notes

- Always test on testnet before mainnet
- Gas budget may need adjustment based on complexity
- Shared objects are accessible to all users
- Owned objects are transferred to specific addresses
- Events are emitted for all state changes

## 🐛 Common Issues

**Build fails:**
- Check Sui CLI version matches framework version
- Ensure all dependencies are correct in Move.toml

**Deployment fails:**
- Verify sufficient gas budget
- Check network connectivity
- Ensure wallet has testnet SUI tokens

**Transaction fails:**
- Verify object ownership
- Check function parameters
- Ensure correct object types

## 📄 License

MIT License - See LICENSE file for details
