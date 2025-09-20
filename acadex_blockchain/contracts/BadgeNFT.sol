pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BadgeNFT is ERC721, Ownable {
    uint256 public badgeCounter = 0;
    
    mapping(address => bool) public hasBadge;

    constructor() ERC721("Achievement Badge", "BADGE") Ownable(msg.sender) {}

    function mintBadge(address student) external onlyOwner {
        require(!hasBadge[student], "Badge already claimed");
        _safeMint(student, badgeCounter);
        hasBadge[student] = true;
        badgeCounter++;
    }
}
