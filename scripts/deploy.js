const {ethers} = require("hardhat");
async function main() {
  const M = await ethers.getContractFactory("NFTMarketplace");
  const m = await M.deploy();
  await m.deployed();
  console.log("NFTMarketplace:", m.address);
}
main();
