// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// gas ussage : 328261
error NotOwner();

contract CounterVault {
    // State varibales
    uint256 public count;
    address immutable owner;

    // Modifier
    modifier ownerOnly() {
        // require(msg.sender == owner, "Not owner");
        if (msg.sender != owner) {
            revert NotOwner();
        }
        _;
    }

    // Constructor
    constructor() {
        owner = msg.sender;
    }

    // funcition who Read state info
    function getCounter() public view returns (uint256) {
        return count;
    }

    // Funtion write only (owner only)
    // Update count value add +1
    function increment() public ownerOnly {
        count++;
    }

    // Update count value substact -1
    function decrement() public ownerOnly {
        require(count > 0, "count is zero");
        count--;
    }

    // Rest the count value = 0
    function reset() public ownerOnly {
        count = 0;
    }
}
