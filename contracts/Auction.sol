// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Auction {
    struct Bid { address bidder; uint256 amount; }
    mapping(uint256=>Bid) public highestBid;
    mapping(uint256=>uint256) public endTime;
    function startAuction(uint256 tokenId, uint256 duration) external {
        endTime[tokenId] = block.timestamp + duration;
    }
    function bid(uint256 tokenId) external payable {
        require(block.timestamp < endTime[tokenId], "Ended");
        require(msg.value > highestBid[tokenId].amount, "Too low");
        if (highestBid[tokenId].bidder != address(0))
            payable(highestBid[tokenId].bidder).transfer(highestBid[tokenId].amount);
        highestBid[tokenId] = Bid(msg.sender, msg.value);
    }
}
