// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint32} from "@fhevm/solidity/lib/FHE.sol";

contract CharityCore is ZamaEthereumConfig {
    using FHE for euint32;
    
    struct Charity {
        address owner;
        string name;
        string description;
        string category;
        euint32 needs; // Encrypted funding needs
        euint32 totalReceived; // Encrypted total donations received
        bool verified;
        uint256 createdAt;
    }
    
    struct Donation {
        address donor;
        uint256 charityId;
        euint32 amount; // Encrypted donation amount
        string purpose; // Encrypted purpose (stored as hash)
        bool isAnonymous;
        uint256 createdAt;
        bool distributed;
    }
    
    mapping(uint256 => Charity) public charities;
    mapping(uint256 => Donation) public donations;
    uint256 public charityCounter;
    uint256 public donationCounter;
    
    // Register a new charity
    function registerCharity(
        string memory name,
        string memory description,
        string memory category,
        euint32 encryptedNeeds
    ) external returns (uint256 charityId) {
        charityId = charityCounter++;
        charities[charityId] = Charity({
            owner: msg.sender,
            name: name,
            description: description,
            category: category,
            needs: encryptedNeeds,
            totalReceived: FHE.asEuint32(0),
            verified: false,
            createdAt: block.timestamp
        });
        emit CharityRegistered(charityId, msg.sender, name);
    }
    
    // Create a donation
    function createDonation(
        uint256 charityId,
        euint32 encryptedAmount,
        string memory purpose,
        bool isAnonymous
    ) external returns (uint256 donationId) {
        require(charityId < charityCounter, "Charity does not exist");
        require(charities[charityId].verified, "Charity not verified");
        
        donationId = donationCounter++;
        donations[donationId] = Donation({
            donor: isAnonymous ? address(0) : msg.sender,
            charityId: charityId,
            amount: encryptedAmount,
            purpose: purpose,
            isAnonymous: isAnonymous,
            createdAt: block.timestamp,
            distributed: false
        });
        
        // Update charity total received (encrypted addition)
        charities[charityId].totalReceived = charities[charityId].totalReceived.add(encryptedAmount);
        
        emit DonationCreated(donationId, charityId, isAnonymous ? address(0) : msg.sender, encryptedAmount);
    }
    
    // Distribute funds to charity
    function distributeFunds(uint256 donationId) external {
        Donation storage donation = donations[donationId];
        require(!donation.distributed, "Already distributed");
        
        Charity storage charity = charities[donation.charityId];
        require(msg.sender == charity.owner, "Not charity owner");
        
        donation.distributed = true;
        emit FundsDistributed(donationId, donation.charityId);
    }
    
    // Verify charity (admin function)
    function verifyCharity(uint256 charityId) external {
        // In production, add access control
        charities[charityId].verified = true;
        emit CharityVerified(charityId);
    }
    
    // Make donation amount publicly decryptable
    function makeDonationDecryptable(uint256 donationId) external {
        Donation storage donation = donations[donationId];
        require(donation.donor == msg.sender || !donation.isAnonymous, "Unauthorized");
        FHE.makePubliclyDecryptable(donation.amount);
        emit DonationMadeDecryptable(donationId);
    }
    
    event CharityRegistered(uint256 indexed charityId, address indexed owner, string name);
    event DonationCreated(uint256 indexed donationId, uint256 indexed charityId, address indexed donor, euint32 amount);
    event FundsDistributed(uint256 indexed donationId, uint256 indexed charityId);
    event CharityVerified(uint256 indexed charityId);
    event DonationMadeDecryptable(uint256 indexed donationId);
}

