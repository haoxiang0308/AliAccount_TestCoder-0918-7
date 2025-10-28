// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义事件
    event ValueUpdated(address indexed user, uint256 oldValue, uint256 newValue, uint256 timestamp);
    event UserAction(address indexed user, string action, uint256 value);
    event DataStored(bytes32 indexed key, string value);

    uint256 public storedValue;
    mapping(address => uint256) public userBalances;

    constructor(uint256 initialValue) {
        storedValue = initialValue;
        emit ValueUpdated(msg.sender, 0, initialValue, block.timestamp);
    }

    // 更新值的函数，会触发事件
    function updateValue(uint256 newValue) public {
        uint256 previousValue = storedValue;
        storedValue = newValue;
        emit ValueUpdated(msg.sender, previousValue, newValue, block.timestamp);
    }

    // 用户操作函数，会触发UserAction事件
    function performAction(string memory action, uint256 value) public {
        userBalances[msg.sender] += value;
        emit UserAction(msg.sender, action, value);
    }

    // 存储数据函数，会触发DataStored事件
    function storeData(bytes32 key, string memory value) public {
        emit DataStored(key, value);
    }

    // 提款函数，会触发事件
    function withdraw(uint256 amount) public {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        emit UserAction(msg.sender, "withdraw", amount);
    }
}