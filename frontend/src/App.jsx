import React, { useState } from 'react';
import { ethers } from 'ethers';
export default function App() {
  const [account, setAccount] = useState(null);
  const connect = async () => {
    const [acc] = await window.ethereum.request({ method: 'eth_requestAccounts' });
    setAccount(acc);
  };
  return (
    <div>
      <h1>NFT Marketplace</h1>
      {account ? <p>Connected: {account}</p> : <button onClick={connect}>Connect Wallet</button>}
    </div>
  );
}
add IPFS pinning
