

async function main() {
  const FarmerMarket = await ethers.getContractFactory("FarmerMarket");
  const contract = await FarmerMarket.deploy();

  await contract.waitForDeployment();

  console.log("🔥 Contract deployed at:", await contract.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});