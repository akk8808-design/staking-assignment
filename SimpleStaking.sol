// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleStaking {

    mapping(address => uint256) public stakedBalance;

    function stake() public payable {
        require(msg.value > 0, "Send ETH");
        stakedBalance[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) public {
        require(stakedBalance[msg.sender] >= amount, "Not enough");

        stakedBalance[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }

    function getMyStake() public view returns (uint256) {
        return stakedBalance[msg.sender];
    }
}