import React, { useState } from 'react';
export default function MintForm({ contract }) {
  const [uri, setUri] = useState('');
  const mint = async () => {
    const tx = await contract.mint(await contract.signer.getAddress(), uri);
    await tx.wait();
    alert('Minted!');
  };
  return (
    <div>
      <input value={uri} onChange={e=>setUri(e.target.value)} placeholder="IPFS URI" />
      <button onClick={mint}>Mint NFT</button>
    </div>
  );
}
