// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录值的更改
    event ValueChanged(
        address indexed changer,
        uint256 oldValue,
        uint256 newValue,
        string message
    );
    
    // 定义另一个事件，用于记录账户余额变化
    event BalanceUpdated(
        address indexed account,
        uint256 newBalance,
        uint256 timestamp
    );
    
    uint256 public value;
    mapping(address => uint256) public balances;
    
    constructor(uint256 initialValue) {
        value = initialValue;
    }
    
    // 函数：更新值并触发ValueChanged事件
    function updateValue(uint256 newValue, string memory message) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue, message);
    }
    
    // 函数：更新账户余额并触发BalanceUpdated事件
    function updateBalance(address account, uint256 newBalance) public {
        balances[account] = newBalance;
        
        // 触发BalanceUpdated事件
        emit BalanceUpdated(account, newBalance, block.timestamp);
    }
    
    // 函数：存款并触发事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        
        // 触发BalanceUpdated事件
        emit BalanceUpdated(msg.sender, balances[msg.sender], block.timestamp);
    }
}