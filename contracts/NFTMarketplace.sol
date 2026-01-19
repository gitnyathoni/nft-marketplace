// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/utils/Counters.sol";
contract NFTMarketplace is ERC721 {
    using Counters for Counters.Counter;
    Counters.Counter private _tokenIds;
    struct Listing { address seller; uint256 price; bool active; }
    mapping(uint256 => Listing) public listings;
    uint256 public fee = 250; // 2.5%
    constructor() ERC721("MarketNFT", "MNFT") {}
    function mint(address to, string memory uri) external returns (uint256) {
        _tokenIds.increment();
        uint256 id = _tokenIds.current();
        _mint(to, id);
        return id;
    }
    function list(uint256 tokenId, uint256 price) external {
        require(ownerOf(tokenId) == msg.sender, "Not owner");
        listings[tokenId] = Listing(msg.sender, price, true);
    }
    function buy(uint256 tokenId) external payable {
        Listing memory l = listings[tokenId];
        require(l.active && msg.value >= l.price, "Invalid");
        listings[tokenId].active = false;
        _transfer(l.seller, msg.sender, tokenId);
        payable(l.seller).transfer(msg.value * (10000 - fee) / 10000);
    }
}
