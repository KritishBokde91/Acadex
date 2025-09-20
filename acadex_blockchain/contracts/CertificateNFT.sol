// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

interface IEduCredit {
    function mintCredits(address student, uint256 amount) external;
    function balanceOf(address account) external view returns (uint256);
}

interface IBadgeNFT {
    function mintBadge(address student) external;
    function hasBadge(address student) external view returns (bool);
}

contract CertificateNFT is ERC721, Ownable {
    uint256 public tokenCounter;
    uint256 public constant CREDITS_PER_CERT = 100;
    uint256 public constant BADGE_THRESHOLD = 3; // Lowered for demo

    IEduCredit public eduCreditContract;
    IBadgeNFT public badgeContract;

    struct Certificate {
        string studentName;
        string eventName;
        string eventDate;
        string location;
        string studentId;
        string instituteId;
        address issuedBy;
    }

    mapping(uint256 => Certificate) private certificates;
    mapping(address => bool) public institutes;
    mapping(address => uint256[]) public studentCertificates;

    event CertificateMinted(uint256 tokenId, address student, address issuedBy);
    event BadgeClaimed(address student);
    event CreditsAwarded(address student, uint256 amount);

    modifier onlyInstitute() {
        require(institutes[msg.sender] || msg.sender == owner(), "Not an approved institute");
        _;
    }

    constructor() ERC721("Education Certificate", "CERT") Ownable(msg.sender) {
        tokenCounter = 0;
        // Owner is automatically an approved institute
        institutes[msg.sender] = true;
    }

    function setContracts(address eduCreditAddress, address badgeAddress) external onlyOwner {
        eduCreditContract = IEduCredit(eduCreditAddress);
        badgeContract = IBadgeNFT(badgeAddress);
    }

    function addInstitute(address _inst) external onlyOwner {
        institutes[_inst] = true;
    }

    function removeInstitute(address _inst) external onlyOwner {
        institutes[_inst] = false;
    }

    function mintCertificate(
        address student,
        string memory studentName,
        string memory eventName,
        string memory eventDate,
        string memory location,
        string memory studentId,
        string memory instituteId
    ) external onlyInstitute {
        uint256 tokenId = tokenCounter;
        _safeMint(student, tokenId);

        certificates[tokenId] = Certificate({
            studentName: studentName,
            eventName: eventName,
            eventDate: eventDate,
            location: location,
            studentId: studentId,
            instituteId: instituteId,
            issuedBy: msg.sender
        });

        studentCertificates[student].push(tokenId);
        
        // Award credits
        if (address(eduCreditContract) != address(0)) {
            eduCreditContract.mintCredits(student, CREDITS_PER_CERT);
            emit CreditsAwarded(student, CREDITS_PER_CERT);
        }

        tokenCounter++;
        emit CertificateMinted(tokenId, student, msg.sender);
        
        // Check if student is eligible for badge
        _checkAndMintBadge(student);
    }

    function _checkAndMintBadge(address student) internal {
        uint256 certCount = balanceOf(student);
        
        if (certCount >= BADGE_THRESHOLD && 
            address(badgeContract) != address(0) && 
            !badgeContract.hasBadge(student)) {
            
            badgeContract.mintBadge(student);
            emit BadgeClaimed(student);
        }
    }

    function getCertificate(uint256 tokenId) external view returns (
        string memory studentName,
        string memory eventName,
        string memory eventDate,
        string memory location,
        string memory studentId,
        string memory instituteId,
        address issuedBy
    ) {
        require(_ownerOf(tokenId) != address(0), "Certificate does not exist");
        Certificate storage cert = certificates[tokenId];

        return (
            cert.studentName,
            cert.eventName,
            cert.eventDate,
            cert.location,
            cert.studentId,
            cert.instituteId,
            cert.issuedBy
        );
    }

    function getStudentCertificates(address student) external view returns (uint256[] memory) {
        return studentCertificates[student];
    }

    function getStudentStats(address student) external view returns (
        uint256 certificateCount,
        uint256 creditsBalance,
        bool hasBadge
    ) {
        certificateCount = balanceOf(student);
        creditsBalance = address(eduCreditContract) != address(0) ? 
                        eduCreditContract.balanceOf(student) : 0;
        hasBadge = address(badgeContract) != address(0) ? 
                   badgeContract.hasBadge(student) : false;
    }

    // Emergency function to manually trigger badge claim
    function claimBadge() external {
        require(balanceOf(msg.sender) >= BADGE_THRESHOLD, "Not enough certificates");
        require(address(badgeContract) != address(0), "Badge contract not set");
        require(!badgeContract.hasBadge(msg.sender), "Badge already claimed");
        
        badgeContract.mintBadge(msg.sender);
        emit BadgeClaimed(msg.sender);
    }
}