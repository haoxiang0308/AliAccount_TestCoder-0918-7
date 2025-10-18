// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录值的更改
    event ValueChanged(address indexed changer, uint256 oldValue, uint256 newValue);
    
    // 定义另一个事件，用于记录账户余额变化
    event BalanceUpdated(address indexed account, uint256 balance);
    
    uint256 public value;
    mapping(address => uint256) public balances;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }
    
    // 修改值的函数，会触发ValueChanged事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    // 更新余额的函数，会触发BalanceUpdated事件
    function updateBalance(address account, uint256 amount) public {
        balances[account] = amount;
        emit BalanceUpdated(account, amount);
    }
    
    // 转账函数，会触发多个事件
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        emit BalanceUpdated(msg.sender, balances[msg.sender]);
        emit BalanceUpdated(to, balances[to]);
    }
}