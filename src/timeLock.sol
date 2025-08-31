// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract TimeLock {

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    struct User {
        string name;
        bool exists;
        uint startTime;
        uint balances;
        uint endTime;
    }

    mapping(address => User) public userMap;

    // Create new user
    function createUser(string memory _name) public {
        require(!userMap[msg.sender].exists, "User already exists");

        User storage newUser = userMap[msg.sender];
        newUser.name = _name;
        newUser.startTime = block.timestamp;
        newUser.endTime = block.timestamp + 30 days;
        newUser.exists = true;
    }

    // Lock Ether for 30 days
    function lock() public payable {
        require(userMap[msg.sender].exists, "No such user exists");

        User storage user = userMap[msg.sender];
        user.balances += msg.value;
        user.startTime = block.timestamp;
        user.endTime = block.timestamp + 30 days;
    }

    // Unlock funds after time lock
    function unlock(uint _amount) public {
        require(userMap[msg.sender].exists, "No such user exists");

        User storage user = userMap[msg.sender];
        require(block.timestamp >= user.endTime, "Unlocking time not reached");
        require(user.balances >= _amount, "Not enough balance");

        user.balances -= _amount;
        payable(msg.sender).transfer(_amount);
    }
}
