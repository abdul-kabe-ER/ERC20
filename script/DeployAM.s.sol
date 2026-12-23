// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {AM} from "../src/AM.sol";

/// @notice Deploys AM and sends the entire initial supply to the deployer's address.
contract DeployAM is Script {
    function run() external returns (AM token) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);
        token = new AM();
        vm.stopBroadcast();
    }
}
