const { ethers } = require("ethers");
const qrcode = require("qrcode");
const nodemailer = require("nodemailer");
require("dotenv").config();

// --- CONFIGURATION ---
const provider = new ethers.providers.JsonRpcProvider(
  process.env.SEPOLIA_RPC_URL
);
const contractAddress = "YOUR_CERTIFICATE_NFT_ADDRESS";
const contractABI = [
  /* PASTE YOUR CertificateNFT ABI HERE */
];
const contract = new ethers.Contract(contractAddress, contractABI, provider);

// Configure your email service (using Nodemailer with Gmail as an example)
const transporter = nodemailer.createTransport({
  service: "gmail",
  auth: {
    user: process.env.EMAIL_USER, // your.email@gmail.com
    pass: process.env.EMAIL_PASS, // Your Gmail App Password
  },
});

// --- MAIN LOGIC ---
async function main() {
  console.log("Listening for CertificateMinted events...");

  contract.on(
    "CertificateMinted",
    async (tokenId, student, issuedBy, event) => {
      try {
        console.log(`\nNew Certificate Minted! Token ID: ${tokenId}`);

        // 1. Get transaction hash from the event object
        const txHash = event.transactionHash;
        console.log(`Transaction Hash: ${txHash}`);

        // 2. Fetch the full certificate details to get the email
        const certDetails = await contract.getCertificate(tokenId);
        const studentName = certDetails[0];
        const studentEmail = certDetails[1];
        const eventName = certDetails[2];

        if (!studentEmail) {
          console.log("No email found for this certificate. Skipping email.");
          return;
        }

        // 3. Create the Etherscan URL
        const url = `https://sepolia.etherscan.io/tx/${txHash}`;
        console.log(`Etherscan URL: ${url}`);

        // 4. Generate the QR code as a Data URL
        const qrCodeDataURL = await qrcode.toDataURL(url);

        // 5. Send the email
        const mailOptions = {
          from: process.env.EMAIL_USER,
          to: studentEmail,
          subject: `Your Certificate for ${eventName} has been issued!`,
          html: `
                    <h1>Congratulations, ${studentName}!</h1>
                    <p>Your certificate for the event "${eventName}" has been successfully minted on the blockchain.</p>
                    <p>You can verify the transaction by scanning the QR code below or clicking the link.</p>
                    <img src="${qrCodeDataURL}" alt="Transaction QR Code">
                    <p><a href="${url}">View Transaction on Etherscan</a></p>
                    <br>
                    <p>Transaction Hash: ${txHash}</p>
                `,
        };

        await transporter.sendMail(mailOptions);
        console.log(`Email successfully sent to ${studentEmail}`);
      } catch (error) {
        console.error("Error processing event:", error);
      }
    }
  );
}

main().catch((error) => {
  console.error("An unexpected error occurred:", error);
  process.exit(1);
});
