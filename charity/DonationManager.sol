// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint32} from "@fhevm/solidity/lib/FHE.sol";

contract DonationManager is ZamaEthereumConfig {
    using FHE for euint32;
    
    struct DonationBatch {
        uint256[] donationIds;
        euint32 totalAmount; // Encrypted total
        uint256 processedAt;
        bool processed;
    }
    
    mapping(uint256 => DonationBatch) public batches;
    uint256 public batchCounter;
    
    // Process multiple donations in a batch
    function processDonationBatch(
        uint256[] memory donationIds,
        euint32[] memory encryptedAmounts
    ) external returns (uint256 batchId) {
        require(donationIds.length == encryptedAmounts.length, "Length mismatch");
        
        batchId = batchCounter++;
        euint32 total = FHE.asEuint32(0);
        
        for (uint256 i = 0; i < encryptedAmounts.length; i++) {
            total = total.add(encryptedAmounts[i]);
        }
        
        batches[batchId] = DonationBatch({
            donationIds: donationIds,
            totalAmount: total,
            processedAt: block.timestamp,
            processed: true
        });
        
        emit BatchProcessed(batchId, donationIds.length, total);
    }
    
    // Make batch total decryptable for transparency
    function makeBatchDecryptable(uint256 batchId) external {
        DonationBatch storage batch = batches[batchId];
        require(batch.processed, "Batch not processed");
        FHE.makePubliclyDecryptable(batch.totalAmount);
        emit BatchMadeDecryptable(batchId);
    }
    
    event BatchProcessed(uint256 indexed batchId, uint256 count, euint32 totalAmount);
    event BatchMadeDecryptable(uint256 indexed batchId);
}

