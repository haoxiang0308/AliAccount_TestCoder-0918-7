// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录转账信息
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 定义一个事件，用于记录状态变更
    event StatusChanged(
        address indexed changer,
        string oldStatus,
        string newStatus
    );
    
    // 合约状态变量
    mapping(address => uint256) public balances;
    string public status = "active";
    
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // 转账函数，会触发Transfer事件
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }
    
    // 更改状态函数，会触发StatusChanged事件
    function changeStatus(string memory _newStatus) public {
        string memory oldStatus = status;
        status = _newStatus;
        
        // 触发StatusChanged事件
        emit StatusChanged(msg.sender, oldStatus, _newStatus);
    }
}