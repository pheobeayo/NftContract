// This setup uses Hardhat Ignition to manage smart contract deployments.
// Learn more about it at https://hardhat.org/ignition

import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const NftContractModule = buildModule("NftContractModule", (m) => {
  
  const name = m.getParameter("name", "My NFT Collection");
  const symbol = m.getParameter("symbol", "MNC");
  const contractURI = m.getParameter("contractURI", "https://api.example.com/contract-metadata");
  const baseTokenURI = m.getParameter("baseTokenURI", "https://api.example.com/token/");

  
  const nftContract = m.contract("NftContract", [
    name,
    symbol,
    contractURI,
    baseTokenURI
  ]);

  return { nftContract };
});

export default NftContractModule;