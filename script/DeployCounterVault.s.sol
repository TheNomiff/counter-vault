// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/CounterValut.sol";

contract DeployCounterVault is Script {
    function run() external {
        vm.startBroadcast();
        new CounterVault();
        vm.stopBroadcast();
    }
}