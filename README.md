# 🎓 EduChain - Decentralized Education Credentials

> **Blockchain-verified academic credentials and decentralized learning records**

Trustless platform for issuing, managing, and verifying educational credentials. Students own their academic records, institutions issue tamper-proof certificates, and employers verify instantly.

## The Problem

**Traditional Education Credentials:**
- ❌ Paper diplomas easily forged
- ❌ Verification takes days/weeks
- ❌ Students don't own their records
- ❌ Expensive background checks
- ❌ Lost credentials require reissuance
- ❌ No portability between institutions
- ❌ Diploma mills & fake degrees

**EduChain Solution:**
- ✅ NFT-based credentials (unforgeable)
- ✅ Instant verification (seconds)
- ✅ Student-owned records
- ✅ Free verification for employers
- ✅ Never lost (blockchain storage)
- ✅ Portable & interoperable
- ✅ Verified institutions only

## How It Works

```
1. Institution Registration
   University applies & gets verified
   ↓
2. Student Enrollment
   Student links wallet to institution
   ↓
3. Course Completion
   Grades recorded on-chain
   ↓
4. Credential Issuance
   Institution mints NFT diploma/certificate
   ↓
5. Student Receives
   NFT appears in student's wallet
   ↓
6. Employer Verification
   Instant on-chain verification
```

## Core Features

### 🎓 Credential Types
- **Degrees** - Bachelor's, Master's, PhD
- **Certificates** - Professional certifications
- **Diplomas** - High school, trade schools
- **Micro-Credentials** - Course completions, skill badges
- **Transcripts** - Full academic records

### 🏛️ Institution Portal
- Apply for verification
- Issue credentials to students
- Manage student records
- Revoke fraudulent credentials
- Batch issuance for graduation

### 📚 Student Dashboard
- View all credentials
- Share verification links
- Control privacy settings
- Download digital certificates
- Transfer credits

### 🔍 Employer Verification
- Instant credential check
- Verify degree authenticity
- Check institution accreditation
- Bulk verification tools
- API integration

### 🛡️ Security & Privacy
- **Zero-knowledge proofs** - Prove degree without revealing GPA
- **Selective disclosure** - Share only needed info
- **Encrypted metadata** - Personal data protected
- **Revocation** - Institutions can revoke if fraud detected

## Smart Contracts

### CredentialNFT.sol (ERC-721)

```solidity
struct Credential {
    uint256 tokenId;
    address student;
    address institution;
    string credentialType;  // "Bachelor", "Master", etc.
    string field;           // "Computer Science"
    uint256 issueDate;
    string metadataURI;     // IPFS link to details
    bool revoked;
}
```

**Key Functions:**
- `issueCredential()` - Institution mints NFT
- `verifyCredential()` - Check authenticity
- `revokeCredential()` - Invalidate if fraudulent
- `getCredentialDetails()` - Fetch metadata

### AcademicRecords.sol

```solidity
struct Transcript {
    address student;
    address institution;
    Course[] courses;
    uint256 gpa;
    bytes32 merkleRoot;  // Privacy-preserving
}

struct Course {
    string name;
    string code;
    uint8 credits;
    string grade;
    uint256 semester;
}
```

**Key Functions:**
- `addCourse()` - Record completed course
- `getTranscript()` - Retrieve full record
- `proveGPA()` - ZK proof of GPA threshold
- `transferCredits()` - Port to new institution

### InstitutionRegistry.sol

Verified registry of accredited institutions.

```solidity
struct Institution {
    address wallet;
    string name;
    string country;
    string accreditation;
    bool verified;
    uint256 credentialsIssued;
}
```

### SkillBadge.sol (ERC-1155)

Multi-token standard for micro-credentials.

## Tech Stack

### Smart Contracts
- **Solidity 0.8.26**
- **Hardhat 3** (development)
- **OpenZeppelin** (ERC-721, ERC-1155, AccessControl)
- **Merkle Trees** (privacy-preserving transcripts)
- **Base L2** (low-cost minting)

### Frontend
- **Next.js 15** (React framework)
- **TypeScript** (type safety)
- **Wagmi 3.x + RainbowKit** (wallet connection)
- **IPFS/Pinata** (credential metadata)
- **QR Code generation** (shareable verification)

### Privacy
- **ZK-SNARKs** (selective disclosure)
- **Merkle proofs** (prove GPA without revealing all grades)
- **Encryption** (sensitive metadata)

## Getting Started

### Install Dependencies

```bash
npm install
```

### Compile Contracts

```bash
npx hardhat compile
```

### Deploy to Testnet

```bash
npx hardhat run scripts/deploy.ts --network baseSepolia
```

### Run Frontend

```bash
cd frontend
npm install
npm run dev
```

Open http://localhost:3000

## Usage

### For Students

1. **Connect Wallet**
   - Link your wallet to your student ID
   
2. **Enroll at Institution**
   - Institution adds you to registry
   
3. **Complete Courses**
   - Grades recorded on-chain automatically
   
4. **Receive Credentials**
   - NFT diploma minted upon graduation
   - Appears in your wallet
   
5. **Share with Employers**
   - Generate verification link or QR code
   - Selective disclosure (choose what to share)

### For Institutions

1. **Apply for Verification**
   - Submit accreditation documents
   - Get approved by governance
   
2. **Enroll Students**
   - Add student wallets to registry
   
3. **Record Grades**
   - Update transcripts as courses complete
   
4. **Issue Credentials**
   - Mint NFT diplomas at graduation
   - Batch mint for entire class
   
5. **Manage Records**
   - View all issued credentials
   - Revoke if fraud detected

### For Employers

1. **Access Verification Portal**
   - No wallet needed
   
2. **Enter Credential ID**
   - Or scan QR code
   
3. **Instant Verification**
   - See degree details
   - Check institution accreditation
   - Verify not revoked
   
4. **Bulk Verification**
   - Upload CSV of candidates
   - Batch verify all credentials

## Credential Types

### Degree NFTs
- **Bachelor's Degree** - 4-year undergraduate
- **Master's Degree** - Graduate programs
- **PhD** - Doctoral degrees
- **Associate Degree** - 2-year programs

### Certificate NFTs
- **Professional Certifications** (PMP, CPA, etc.)
- **Trade Certifications** (Electrician, Plumber)
- **IT Certifications** (AWS, Cisco, CompTIA)
- **Medical Licenses** (RN, MD)

### Micro-Credentials
- **Course Completion** - Individual classes
- **Skill Badges** - Specific competencies
- **Bootcamp Certificates** - Coding bootcamps
- **MOOCs** - Online course platforms

## Security Features

### Anti-Fraud Measures
- ✅ **Institution verification** - Only accredited schools can issue
- ✅ **Student-wallet binding** - Can't transfer credentials
- ✅ **Revocation mechanism** - Institutions can invalidate
- ✅ **Timestamp verification** - Backdating impossible
- ✅ **Merkle proofs** - Tamper-evident transcripts

### Privacy Protections
- ✅ **Selective disclosure** - Share only what's needed
- ✅ **ZK proofs** - Prove GPA > 3.5 without revealing exact
- ✅ **Encrypted metadata** - Personal data protected
- ✅ **Access control** - Student controls who sees what

## Pricing

| Action | Cost (Base L2) |
|--------|----------------|
| Issue Credential | ~$0.40 |
| Verify Credential | FREE (read-only) |
| Record Course Grade | ~$0.20 |
| Institution Registration | ~$5.00 (one-time) |

**No subscription fees. Only gas costs.**

## Use Cases

### University Degrees
- Harvard issues blockchain diplomas
- MIT students own their transcripts
- Employers verify Cambridge degrees instantly

### Professional Certifications
- CPA exam results as NFTs
- Medical licenses verifiable globally
- Bar association credentials

### Online Learning
- Coursera/Udemy course completions
- Coding bootcamp certificates
- LinkedIn Learning badges

### International Recognition
- Chinese degree verified in USA
- Indian engineering credentials recognized globally
- Transfer credits between countries

## Roadmap

### ✅ V1 (Current)
- [x] NFT credential issuance
- [x] Institution registry
- [x] Student dashboards
- [x] Employer verification
- [x] Basic privacy controls

### 🚧 V2 (Next)
- [ ] ZK-SNARK proofs
- [ ] Cross-chain credentials
- [ ] AI skill verification
- [ ] Decentralized accreditation DAO
- [ ] API for HR platforms

### 🔮 V3 (Future)
- [ ] Learning NFTs (track progress)
- [ ] Credential marketplace (hire based on skills)
- [ ] Reputation scoring
- [ ] Lifelong learning passport
- [ ] Global credential standard

## Legal & Compliance

**⚠️ Important:** This is a technical verification system.

- ✅ Complements official transcripts
- ✅ Valid for background checks (in some jurisdictions)
- ✅ Accepted by progressive employers
- ❌ Not a replacement for official university records (yet)
- ❌ Legal recognition varies by country

**Check local education laws before relying solely on blockchain credentials.**

## Contributing

Focus areas:
- Privacy enhancements (ZK-SNARKs)
- Institution onboarding
- Employer integrations
- Cross-chain compatibility

## License

MIT

---

**Built with ❤️ by NinjjjaBot**

**LFG! Decentralize education. 🎓🔐**
