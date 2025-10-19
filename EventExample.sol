// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name);
    event Transfer(address indexed from, address indexed to, uint256 amount);

    uint256 public value;
    mapping(address => uint256) public balances;

    constructor() {
        value = 0;
    }

    // 触发ValueChanged事件的函数
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // 触发UserRegistered事件的函数
    function registerUser(string memory _name) public {
        emit UserRegistered(msg.sender, _name);
    }

    // 触发Transfer事件的函数
    function transfer(address _to, uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        emit Transfer(msg.sender, _to, _amount);
    }

    // 为测试目的增加余额
    function addBalance(uint256 _amount) public {
        balances[msg.sender] += _amount;
    }
}