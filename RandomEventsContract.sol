// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventsContract {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;
    mapping(address => uint256) public balances;

    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
        emit LogMessage("Contract deployed", block.timestamp);
    }

    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        emit LogMessage("Value updated", block.timestamp);
    }

    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
        emit LogMessage("Transfer completed", block.timestamp);
    }

    function deposit(uint256 amount) public {
        balances[msg.sender] += amount;
        emit LogMessage("Deposit made", block.timestamp);
    }

    function getValue() public view returns (uint256) {
        return value;
    }
}