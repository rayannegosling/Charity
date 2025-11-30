// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint32} from "@fhevm/solidity/lib/FHE.sol";

contract ImpactTracker is ZamaEthereumConfig {
    using FHE for euint32;
    
    struct ImpactMetric {
        uint256 charityId;
        euint32 value; // Encrypted impact value
        string metricType; // e.g., "people_helped", "meals_provided"
        uint256 recordedAt;
    }
    
    mapping(uint256 => ImpactMetric[]) public charityImpacts;
    mapping(uint256 => euint32) public charityTotalImpact; // Encrypted total impact
    
    // Record impact metric for a charity
    function recordImpact(
        uint256 charityId,
        euint32 encryptedValue,
        string memory metricType
    ) external returns (uint256 metricId) {
        ImpactMetric memory metric = ImpactMetric({
            charityId: charityId,
            value: encryptedValue,
            metricType: metricType,
            recordedAt: block.timestamp
        });
        
        charityImpacts[charityId].push(metric);
        charityTotalImpact[charityId] = charityTotalImpact[charityId].add(encryptedValue);
        
        metricId = charityImpacts[charityId].length - 1;
        emit ImpactRecorded(charityId, metricId, metricType, encryptedValue);
    }
    
    // Get aggregated impact (can be decrypted)
    function getTotalImpact(uint256 charityId) external view returns (euint32) {
        return charityTotalImpact[charityId];
    }
    
    // Make impact publicly decryptable for transparency
    function makeImpactDecryptable(uint256 charityId) external {
        FHE.makePubliclyDecryptable(charityTotalImpact[charityId]);
        emit ImpactMadeDecryptable(charityId);
    }
    
    event ImpactRecorded(uint256 indexed charityId, uint256 indexed metricId, string metricType, euint32 value);
    event ImpactMadeDecryptable(uint256 indexed charityId);
}

