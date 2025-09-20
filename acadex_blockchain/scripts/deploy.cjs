const hre = require("hardhat");

async function main() {
  console.log("Starting deployment...");

  try {
    // Deploy EduCredit
    console.log("Deploying EduCredit...");
    const EduCredit = await hre.ethers.getContractFactory("EduCredit");
    const eduCredit = await EduCredit.deploy();
    await eduCredit.deployed();
    const eduCreditAddress = eduCredit.address;
    console.log("EduCredit deployed to:", eduCreditAddress);

    // Deploy BadgeNFT
    console.log("Deploying BadgeNFT...");
    const BadgeNFT = await hre.ethers.getContractFactory("BadgeNFT");
    const badgeNFT = await BadgeNFT.deploy();
    await badgeNFT.deployed();
    const badgeNFTAddress = badgeNFT.address;
    console.log("BadgeNFT deployed to:", badgeNFTAddress);

    // Deploy CertificateNFT
    console.log("Deploying CertificateNFT...");
    const CertificateNFT = await hre.ethers.getContractFactory(
      "CertificateNFT"
    );
    const certificateNFT = await CertificateNFT.deploy();
    await certificateNFT.deployed();
    const certificateNFTAddress = certificateNFT.address;
    console.log("CertificateNFT deployed to:", certificateNFTAddress);

    // Set contract addresses in CertificateNFT
    console.log("Setting contract addresses...");
    const setContractsTx = await certificateNFT.setContracts(
      eduCreditAddress,
      badgeNFTAddress
    );
    await setContractsTx.wait();
    console.log("Contract addresses set successfully");

    // Transfer ownership of EduCredit and BadgeNFT to CertificateNFT
    console.log("Transferring ownership...");
    const transferCredit = await eduCredit.transferOwnership(
      certificateNFTAddress
    );
    await transferCredit.wait();

    const transferBadge = await badgeNFT.transferOwnership(
      certificateNFTAddress
    );
    await transferBadge.wait();
    console.log("Ownership transferred successfully");

    console.log("\n=== DEPLOYMENT SUMMARY ===");
    console.log("EduCredit:", eduCreditAddress);
    console.log("BadgeNFT:", badgeNFTAddress);
    console.log("CertificateNFT:", certificateNFTAddress);
    console.log("===========================");

    // Test minting a certificate
    console.log("\nTesting certificate minting...");
    const [deployer] = await hre.ethers.getSigners();

    const mintTx = await certificateNFT.mintCertificate(
      deployer.address,
      "John Doe",
      "Blockchain Workshop",
      "2024-03-15",
      "Mumbai",
      "ST001",
      "INST001"
    );
    await mintTx.wait();
    console.log("Test certificate minted successfully!");

    // Check stats
    const stats = await certificateNFT.getStudentStats(deployer.address);
    console.log("Student stats:", {
      certificates: stats.certificateCount.toString(),
      credits: stats.creditsBalance.toString(),
      hasBadge: stats.hasBadge,
    });
  } catch (error) {
    console.error("Deployment failed:", error);
    process.exit(1);
  }
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
