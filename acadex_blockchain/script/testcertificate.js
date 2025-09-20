const hre = require("hardhat");

async function main() {
  const [owner, institute1, institute2, student1] =
    await hre.ethers.getSigners();

  // Deploy all contracts
  const EduCredit = await hre.ethers.getContractFactory("EduCredit");
  const eduCredit = await EduCredit.deploy();
  await eduCredit.deployed();

  const BadgeNFT = await hre.ethers.getContractFactory("BadgeNFT");
  const badgeNFT = await BadgeNFT.deploy();
  await badgeNFT.deployed();

  const CertificateNFT = await hre.ethers.getContractFactory("CertificateNFT");
  const certNFT = await CertificateNFT.deploy(
    eduCredit.address,
    badgeNFT.address
  );
  await certNFT.deployed();

  console.log("Contracts deployed:");
  console.log("EduCredit:", eduCredit.address);
  console.log("BadgeNFT:", badgeNFT.address);
  console.log("CertificateNFT:", certNFT.address);

  // --- FIX: Give CertificateNFT permission to mint ---
  console.log("\nTransferring ownership to CertificateNFT contract...");
  await eduCredit.transferOwnership(certNFT.address);
  await badgeNFT.transferOwnership(certNFT.address);
  console.log("Ownership transferred.");
  // ---------------------------------------------------

  // --- Authorization Step (Done by the Owner) ---
  console.log("\nAdding institutes...");
  await certNFT.addInstitute(institute1.address);
  await certNFT.addInstitute(institute2.address);
  console.log(`Institute 1 (${institute1.address}) added.`);
  console.log(`Institute 2 (${institute2.address}) added.`);

  // The rest of your script follows...
  console.log("\nMinting certificates for Alice...");
  await certNFT
    .connect(institute1)
    .mintCertificate(
      student1.address,
      "Alice",
      "Blockchain Workshop",
      "2025-09-20",
      "College Hall",
      "S001",
      "C001"
    );
  // ...etc
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
