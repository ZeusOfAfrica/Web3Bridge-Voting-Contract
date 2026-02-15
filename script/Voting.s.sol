// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import {Voting} from "../src/Voting.sol";

contract VotingScript is Script {
    Voting public votingContract;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        votingContract = new Voting();

        vm.stopBroadcast();
    }
}
