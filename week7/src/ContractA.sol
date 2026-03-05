// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract ContractA {
    uint256 internal y;
    uint256 public z;

    modifier onlyZ() {
        assert(z == 10);
        _;
    }

    function x(uint i) public {
        z = i;
    }

    constructor() {
        z = 10;
    }

}


contract ContractB is ContractA {
    // function y(uint i) public onlyZ {
    //     x(i);
    // }
}

