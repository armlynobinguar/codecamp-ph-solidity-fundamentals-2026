// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TokenTransfer {
    // TODO 1: Create a mapping to store token balances
    mapping(address => uint256) public balances; // DONE: Mapping created

    // TODO 2: Create an owner variable to store the contract deployer
    address public owner; // DONE: Owner variable declared

    constructor() {
        owner = msg.sender; // DONE: Owner set in constructor
    }

    // TODO 3: Only owner can mint, increase balances[to] by amount
    function mint(address to, uint256 amount) public {
        // require only owner
        require(msg.sender == owner, "Only owner can mint"); // DONE: Owner check
        // balances[to] += amount;
        balances[to] += amount; // DONE: Minting logic
    }

    // TODO 4: Write a standard transfer function
    // Check sufficient balance → deduct from sender → add to receiver
    function transfer(address to, uint256 amount) public {
        // code here
        require(balances[msg.sender] >= amount, "Insufficient balance"); // DONE: Balance check
        balances[msg.sender] -= amount; // DONE: Deduct from sender
        balances[to] += amount; // DONE: Add to receiver
    }
}