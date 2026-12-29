// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {ProjectToken} from "../src/ProjectToken.sol";

contract DeployProjectToken is Script {
    function run() external returns (ProjectToken token) {
        uint256 initialSupply = 1_000_000 ether;
        uint256 maxSupply = 10_000_000 ether;

        vm.startBroadcast();
        token = new ProjectToken("Project Token", "PRJ", initialSupply, maxSupply, msg.sender);
        vm.stopBroadcast();
    }
}
