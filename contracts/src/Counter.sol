// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Counter
/// @notice Minimal counter used to prove the toolchain works end to end.
contract Counter {
    uint256 public number;
    address public immutable owner;

    event NumberChanged(address indexed by, uint256 newNumber);

    error NotOwner();

    constructor() {
        owner = msg.sender;
    }

    function setNumber(uint256 newNumber) public {
        if (msg.sender != owner) revert NotOwner();
        number = newNumber;
        emit NumberChanged(msg.sender, newNumber);
    }

    function increment() public {
        number++;
        emit NumberChanged(msg.sender, number);
    }
}
