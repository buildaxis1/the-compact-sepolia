// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import { Script, console } from "forge-std/Script.sol";
import { TheCompact } from "../src/TheCompact.sol";

contract DeploySepoliaScript is Script {
    TheCompact public theCompact;

    function setUp() public { }

    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        // Deploy TheCompact directly (simpler approach for testnet)
        theCompact = new TheCompact();

        console.log("TheCompact deployed at:", address(theCompact));
        console.log("Contract name:", theCompact.name());

        vm.stopBroadcast();
    }
}
