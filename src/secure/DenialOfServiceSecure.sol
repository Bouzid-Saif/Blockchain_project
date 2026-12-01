pragma solidity ^0.8.20;

contract DenialOfServiceSecure {
    uint256 public highestBid;
    address payable public highestBidder;

    mapping(address => uint256) public pendingReturns;

    function bid() external payable {
        require(msg.value > highestBid, "Bid too low");

        if (highestBidder != address(0)) {
            pendingReturns[highestBidder] += highestBid;
        }

        highestBid = msg.value;
        highestBidder = payable(msg.sender);
    }

    function withdrawRefund() external {
        uint256 amount = pendingReturns[msg.sender];

        require(amount > 0, "No refund available");

        pendingReturns[msg.sender] = 0;

        (bool success,) = payable(msg.sender).call{value: amount}("");

        require(success, "Refund transfer failed");
    }
}
