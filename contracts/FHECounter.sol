// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./TFHE.sol";

contract FHECounter {
    euint32 private counter;

    event Increment(address indexed sender, uint32 newValue);

    constructor() {
        counter = TFHE.asEuint32(0);
    }

    function increment() public {
        counter = TFHE.add(counter, TFHE.asEuint32(1));
        emit Increment(msg.sender, euint32.unwrap(counter));
    }

    function getCounter() public view returns (uint32) {
        return euint32.unwrap(counter);
    }
}
