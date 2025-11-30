import { ethers } from "hardhat";
import * as dotenv from "dotenv";

dotenv.config();

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying contracts...");
  const balance = await ethers.provider.getBalance(deployer.address);
  console.log("Account balance:", ethers.formatEther(balance), "ETH");

  // Deploy CharityCore
  console.log("\nDeploying CharityCore...");
  const CharityCore = await ethers.getContractFactory("CharityCore");
  const charityCore = await CharityCore.deploy();
  await charityCore.waitForDeployment();
  const charityCoreAddress = await charityCore.getAddress();
  console.log("CharityCore deployed to:", charityCoreAddress);

  // Deploy DonationManager
  console.log("\nDeploying DonationManager...");
  const DonationManager = await ethers.getContractFactory("DonationManager");
  const donationManager = await DonationManager.deploy();
  await donationManager.waitForDeployment();
  const donationManagerAddress = await donationManager.getAddress();
  console.log("DonationManager deployed to:", donationManagerAddress);

  // Deploy ImpactTracker
  console.log("\nDeploying ImpactTracker...");
  const ImpactTracker = await ethers.getContractFactory("ImpactTracker");
  const impactTracker = await ImpactTracker.deploy();
  await impactTracker.waitForDeployment();
  const impactTrackerAddress = await impactTracker.getAddress();
  console.log("ImpactTracker deployed to:", impactTrackerAddress);

  // Summary
  console.log("\n" + "=".repeat(60));
  console.log("Deployment Summary");
  console.log("=".repeat(60));
  console.log("CHARITY_CORE:", charityCoreAddress);
  console.log("DONATION_MANAGER:", donationManagerAddress);
  console.log("IMPACT_TRACKER:", impactTrackerAddress);
  console.log("=".repeat(60));

  // Save addresses to .env format
  console.log("\nAdd these to your .env file:");
  console.log(`CHARITY_CORE_ADDRESS=${charityCoreAddress}`);
  console.log(`DONATION_MANAGER_ADDRESS=${donationManagerAddress}`);
  console.log(`IMPACT_TRACKER_ADDRESS=${impactTrackerAddress}`);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });

