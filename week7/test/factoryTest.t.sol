// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

import "forge-std/Test.sol";
import "../src/NumberFactory.sol";
import {console} from "forge-std/console.sol";

// 1. IMPORT YOUR CHILD CONTRACT HERE
// import "../src/YourChildContractName.sol"; 

contract factoryTest is Test {
    NumberFactory nFactory;

    function setUp() public {
        nFactory = new NumberFactory();
    }

    function testChildDep() public {
        uint256 myNumber = 123456;

        console.log("=== 1. THE FACTORY ADDRESS ===");
        console.logAddress(address(nFactory));

        console.log("\n=== 2. EVM SALT VARIATIONS ===");
        // If your factory does: new Contract{salt: bytes32(myNumber)}()
        console.log("If Salt is cast from Number: ");
        console.logBytes32(bytes32(myNumber));
        
        // If your factory does: new Contract{salt: keccak256(abi.encodePacked("123456"))}()
        console.log("If Salt is hashed from String:");
        console.logBytes32(keccak256(abi.encodePacked("123456")));


        console.log("\n=== 3. EVM INITCODEHASH VARIATIONS ===");
        // -----------------------------------------------------------------
        // IMPORTANT: UNCOMMENT THIS BLOCK AND UPDATE THE CONTRACT NAME
        // -----------------------------------------------------------------
        /*
        bytes memory baseCode = type(YourChildContractName).creationCode;

        // If your child contract has NO constructor arguments:
        console.log("If NO Constructor Arguments:");
        console.logBytes32(keccak256(baseCode));

        // If your child contract takes '123456' in its constructor:
        // e.g., constructor(uint256 _num) { ... }
        bytes memory codeWithArgs = abi.encodePacked(baseCode, abi.encode(myNumber));
        console.log("If WITH Constructor Argument (123456):");
        console.logBytes32(keccak256(codeWithArgs));
        */


        console.log("\n=== 4. EXECUTING DEPLOYMENT ===");
        nFactory.registerNumber(myNumber);
    }
}