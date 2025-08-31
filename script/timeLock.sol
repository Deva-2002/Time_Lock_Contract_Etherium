// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {timeLock} from "../src/timeLock.sol";

contract CounterScript is Script {
    timeLock public timelock;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        timelock = new timeLock();

        vm.stopBroadcast();
    }
}
