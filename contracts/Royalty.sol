// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Royalty {
    mapping(uint256 => address) public creators;
    mapping(uint256 => uint256) public royaltyBps;
    function setRoyalty(uint256 tokenId, address creator, uint256 bps) external {
        creators[tokenId] = creator;
        royaltyBps[tokenId] = bps;
    }
    function royaltyInfo(uint256 tokenId, uint256 salePrice) external view returns (address, uint256) {
        return (creators[tokenId], salePrice * royaltyBps[tokenId] / 10000);
    }
}
