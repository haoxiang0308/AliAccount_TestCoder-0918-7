// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;

    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 修改值的函数，会触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        
        // 触发LogMessage事件
        emit LogMessage("Value updated", block.timestamp);
    }

    // 模拟转账的函数，触发Transfer事件
    function simulateTransfer(address to, uint256 amount) public {
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
        
        // 触发LogMessage事件
        emit LogMessage("Transfer executed", block.timestamp);
    }
}