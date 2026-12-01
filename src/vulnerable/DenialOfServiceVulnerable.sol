pragma solidity ^0.8.20;

contract DenialOfServiceVulnerable {
    uint256 public highestBid;
    address payable public highestBidder;

    function bid() external payable {
        require(msg.value > highestBid, "Bid too low");

        if (highestBidder != address(0)) {
            (bool success,) = highestBidder.call{value: highestBid}("");

            require(success, "Refund failed");
        }

        highestBid = msg.value;
        highestBidder = payable(msg.sender);
    }
}
