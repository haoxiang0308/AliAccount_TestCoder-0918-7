// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录转账信息
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 定义一个事件，用于记录用户信息更新
    event UserInfoUpdated(
        address indexed user,
        string name,
        uint256 age
    );
    
    // 合约余额映射
    mapping(address => uint256) public balances;
    
    // 构造函数，为部署者设置初始余额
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
    
    // 更新用户信息函数，会触发UserInfoUpdated事件
    function updateUserInfo(string memory _name, uint256 _age) public {
        // 触发UserInfoUpdated事件
        emit UserInfoUpdated(msg.sender, _name, _age);
    }
    
    // 获取指定地址的余额
    function getBalance(address _addr) public view returns (uint256) {
        return balances[_addr];
    }
}