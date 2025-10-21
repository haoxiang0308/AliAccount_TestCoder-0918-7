// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name, uint256 timestamp);
    event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 public value;
    mapping(address => uint256) public balances;

    constructor(uint256 initialValue) {
        value = initialValue;
        // 触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    function updateValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        // 触发事件
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    function registerUser(string memory name) public {
        // 触发事件
        emit UserRegistered(msg.sender, name, block.timestamp);
    }

    function sendFunds(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        balances[to] += amount;
        // 触发事件
        emit Transfer(msg.sender, to, amount);
    }

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }
}