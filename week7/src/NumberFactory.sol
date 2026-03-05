// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract NumberFactory {

    event YYY(address indexed);
    
    function registerNumber(uint256 _no) external {
        
        // deploy clone
        bytes32 y = keccak256(abi.encodePacked(_no));
        NumberChildren n = new NumberChildren {salt: y} (_no);
        emit YYY(address(n));
    }
}


contract NumberChildren {
    uint256 ownerNumber;
    

    constructor(uint256 _no) {
        ownerNumber = _no;
    }

    function checkHash() public {
    }
}


/*  CREATE2 is an opcode that allows address prediction by the hashing using keccat256 of 4 components in an orderly manner and are as follows;
    
    0xff, 
    sender's address (which in this instance is the factory contract address), 
    salt (which is a random value ), 
    hash of the bytecode of the contract to be deployed (which is the child's contract bytecode)

    lastly the address is gotten from the last 20 bytes of the returned hash 

*/