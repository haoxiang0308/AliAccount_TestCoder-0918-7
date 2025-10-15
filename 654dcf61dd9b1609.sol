// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录数值更改
    event ValueChanged(address indexed changer, uint256 oldValue, uint256 newValue);
    
    // 定义一个事件，用于记录转账
    event Transfer(address indexed from, address indexed to, uint256 value);
    
    uint256 public value;
    address public owner;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        owner = msg.sender;
    }
    
    // 更改值的函数，会触发ValueChanged事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    // 转账函数，会触发Transfer事件
    function transfer(address to, uint256 amount) public {
        require(msg.sender != to, "Cannot transfer to self");
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
    }
}