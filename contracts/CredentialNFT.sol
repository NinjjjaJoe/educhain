// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/AccessControl.sol";
import "@openzeppelin/contracts/security/Pausable.sol";

/**
 * @title CredentialNFT
 * @notice NFT-based educational credentials (diplomas, certificates, degrees)
 * @dev Non-transferable soul-bound tokens for academic credentials
 */
contract CredentialNFT is ERC721, AccessControl, Pausable {
    
    bytes32 public constant INSTITUTION_ROLE = keccak256("INSTITUTION_ROLE");
    bytes32 public constant VERIFIER_ROLE = keccak256("VERIFIER_ROLE");
    
    enum CredentialType {
        HighSchoolDiploma,
        AssociateDegree,
        BachelorDegree,
        MasterDegree,
        DoctorateDegree,
        Certificate,
        MicroCredential
    }
    
    struct Credential {
        uint256 tokenId;
        address student;
        address institution;
        CredentialType credentialType;
        string field;              // e.g., "Computer Science"
        string institutionName;
        uint256 issueDate;
        uint256 graduationYear;
        string metadataURI;        // IPFS link to full details
        bool revoked;
        bytes32 transcriptHash;    // Hash of full transcript
    }
    
    /// @notice Token ID => Credential
    mapping(uint256 => Credential) public credentials;
    
    /// @notice Student => list of credential token IDs
    mapping(address => uint256[]) public studentCredentials;
    
    /// @notice Institution => list of issued credential IDs
    mapping(address => uint256[]) public institutionCredentials;
    
    /// @notice Institution => verified status
    mapping(address => bool) public verifiedInstitutions;
    
    /// @notice Institution metadata
    mapping(address => string) public institutionNames;
    
    uint256 public nextTokenId = 1;
    uint256 public totalCredentialsIssued;
    
    /// @notice Events
    event CredentialIssued(
        uint256 indexed tokenId,
        address indexed student,
        address indexed institution,
        CredentialType credentialType,
        string field
    );
    
    event CredentialRevoked(
        uint256 indexed tokenId,
        address indexed institution,
        string reason
    );
    
    event InstitutionVerified(
        address indexed institution,
        string name
    );
    
    event InstitutionRevoked(
        address indexed institution
    );
    
    constructor() ERC721("EduChain Credential", "EDUCRED") {
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
        _grantRole(VERIFIER_ROLE, msg.sender);
    }
    
    /**
     * @notice Register and verify an institution
     * @param _institution Institution wallet address
     * @param _name Institution name
     */
    function verifyInstitution(
        address _institution,
        string calldata _name
    ) external onlyRole(VERIFIER_ROLE) {
        require(_institution != address(0), "Invalid address");
        require(!verifiedInstitutions[_institution], "Already verified");
        
        verifiedInstitutions[_institution] = true;
        institutionNames[_institution] = _name;
        _grantRole(INSTITUTION_ROLE, _institution);
        
        emit InstitutionVerified(_institution, _name);
    }
    
    /**
     * @notice Issue a credential to a student
     * @param _student Student wallet address
     * @param _credentialType Type of credential
     * @param _field Field of study
     * @param _graduationYear Year of graduation
     * @param _metadataURI IPFS URI with full credential details
     * @param _transcriptHash Hash of academic transcript
     */
    function issueCredential(
        address _student,
        CredentialType _credentialType,
        string calldata _field,
        uint256 _graduationYear,
        string calldata _metadataURI,
        bytes32 _transcriptHash
    ) external onlyRole(INSTITUTION_ROLE) whenNotPaused returns (uint256) {
        require(_student != address(0), "Invalid student address");
        require(verifiedInstitutions[msg.sender], "Institution not verified");
        require(_graduationYear <= block.timestamp / 365 days + 1970, "Invalid year");
        
        uint256 tokenId = nextTokenId++;
        
        _safeMint(_student, tokenId);
        
        credentials[tokenId] = Credential({
            tokenId: tokenId,
            student: _student,
            institution: msg.sender,
            credentialType: _credentialType,
            field: _field,
            institutionName: institutionNames[msg.sender],
            issueDate: block.timestamp,
            graduationYear: _graduationYear,
            metadataURI: _metadataURI,
            revoked: false,
            transcriptHash: _transcriptHash
        });
        
        studentCredentials[_student].push(tokenId);
        institutionCredentials[msg.sender].push(tokenId);
        totalCredentialsIssued++;
        
        emit CredentialIssued(
            tokenId,
            _student,
            msg.sender,
            _credentialType,
            _field
        );
        
        return tokenId;
    }
    
    /**
     * @notice Verify a credential's authenticity
     * @param _tokenId Credential token ID
     * @return valid Whether credential is valid and not revoked
     * @return credential Full credential details
     */
    function verifyCredential(uint256 _tokenId)
        external
        view
        returns (bool valid, Credential memory credential)
    {
        credential = credentials[_tokenId];
        
        valid = _exists(_tokenId) && 
                !credential.revoked &&
                verifiedInstitutions[credential.institution];
    }
    
    /**
     * @notice Revoke a credential (institution only)
     * @param _tokenId Token ID to revoke
     * @param _reason Reason for revocation
     */
    function revokeCredential(
        uint256 _tokenId,
        string calldata _reason
    ) external onlyRole(INSTITUTION_ROLE) {
        Credential storage credential = credentials[_tokenId];
        
        require(_exists(_tokenId), "Credential doesn't exist");
        require(credential.institution == msg.sender, "Not your credential");
        require(!credential.revoked, "Already revoked");
        
        credential.revoked = true;
        
        emit CredentialRevoked(_tokenId, msg.sender, _reason);
    }
    
    /**
     * @notice Get all credentials for a student
     * @param _student Student address
     */
    function getStudentCredentials(address _student)
        external
        view
        returns (uint256[] memory)
    {
        return studentCredentials[_student];
    }
    
    /**
     * @notice Get all credentials issued by an institution
     * @param _institution Institution address
     */
    function getInstitutionCredentials(address _institution)
        external
        view
        returns (uint256[] memory)
    {
        return institutionCredentials[_institution];
    }
    
    /**
     * @notice Get credential details
     * @param _tokenId Token ID
     */
    function getCredential(uint256 _tokenId)
        external
        view
        returns (Credential memory)
    {
        require(_exists(_tokenId), "Credential doesn't exist");
        return credentials[_tokenId];
    }
    
    /**
     * @notice Batch issue credentials (graduation ceremony)
     * @param _students Array of student addresses
     * @param _credentialType Type of credential
     * @param _field Field of study
     * @param _graduationYear Graduation year
     * @param _metadataURIs Array of IPFS URIs
     * @param _transcriptHashes Array of transcript hashes
     */
    function batchIssueCredentials(
        address[] calldata _students,
        CredentialType _credentialType,
        string calldata _field,
        uint256 _graduationYear,
        string[] calldata _metadataURIs,
        bytes32[] calldata _transcriptHashes
    ) external onlyRole(INSTITUTION_ROLE) whenNotPaused {
        require(
            _students.length == _metadataURIs.length &&
            _students.length == _transcriptHashes.length,
            "Array length mismatch"
        );
        
        for (uint256 i = 0; i < _students.length; i++) {
            issueCredential(
                _students[i],
                _credentialType,
                _field,
                _graduationYear,
                _metadataURIs[i],
                _transcriptHashes[i]
            );
        }
    }
    
    /**
     * @notice Override transfer to make soul-bound (non-transferable)
     */
    function _transfer(
        address from,
        address to,
        uint256 tokenId
    ) internal virtual override {
        require(from == address(0), "Credentials are non-transferable");
        super._transfer(from, to, tokenId);
    }
    
    /**
     * @notice Pause credential issuance (emergency)
     */
    function pause() external onlyRole(DEFAULT_ADMIN_ROLE) {
        _pause();
    }
    
    /**
     * @notice Unpause
     */
    function unpause() external onlyRole(DEFAULT_ADMIN_ROLE) {
        _unpause();
    }
    
    /**
     * @notice Required override for AccessControl
     */
    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721, AccessControl)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
