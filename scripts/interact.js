

async function main() {
  const contractAddress = "0x5FbDB2315678afecb367f032d93F642f64180aa3";

  const FarmerMarket = await ethers.getContractFactory("FarmerMarket");
  const contract = await FarmerMarket.attach(contractAddress);

  // Get accounts
  const [farmer, customer] = await ethers.getSigners();

  console.log("Farmer:", farmer.address);
  console.log("Customer:", customer.address);

  // 🌾 Farmer lists product
  const tx1 = await contract.connect(farmer).listProduct(
    "Tomatoes",
    100,
    10
  );
  await tx1.wait();
  console.log("✅ Product listed");

  // 🛒 Customer places order
  const tx2 = await contract.connect(customer).placeOrder(1, 20);
  await tx2.wait();
  console.log("✅ Order placed");

  // 📊 Read product
  const product = await contract.getProduct(1);
  console.log("📦 Product:", product);

  // 📦 Read order
  const order = await contract.getOrder(1);
  console.log("🧾 Order:", order);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});