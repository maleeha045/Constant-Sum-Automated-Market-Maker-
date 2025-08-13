// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Token0} from "../src/token0.sol";
import {Token1} from "../src/token1.sol";

import {CSAMM} from "../src/CSAMM.sol";

import "forge-std/Script.sol";

// import "../lib/forge-std/src/Vm.sol";

contract DeployScript is Script {
    function run() public {
        vm.startBroadcast();

        // Deploy the ERC20 token contract
        Token0 token0 = new Token0();

        // Log the ERC20 token address
        console.log("Token0 Address:", address(token0));

        vm.stopBroadcast();

        vm.startBroadcast();

        // Deploy the ERC20 token contract
        Token1 token1 = new Token1();

        // Log the ERC20 token address
        console.log("Token1 Address:", address(token1));

        vm.stopBroadcast();

        vm.startBroadcast();

        // Deploy the Wallet contract and pass the ERC20 token address to the constructor
        CSAMM csamm = new CSAMM(address(token0), address(token1));

        // Log the Wallet contract address
        console.log("CSAMM Contract Address:", address(csamm));

        vm.stopBroadcast();
    }
}
