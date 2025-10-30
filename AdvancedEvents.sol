// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract AdvancedEvents {
    // 定义各种类型的事件
    event SimpleEvent(string message);
    event NumberEvent(uint256 indexed number, string description);
    event AddressEvent(address indexed user, address indexed target);
    event ComplexEvent(
        address indexed user,
        uint256 value,
        string data,
        bytes32 indexed hash,
        bool status
    );
    
    // 记录操作历史的事件
    event Operation(
        address indexed operator,
        string operationType,
        uint256 timestamp,
        bytes data
    );
    
    uint256 public lastNumber;
    address public owner;
    
    constructor() {
        owner = msg.sender;
        // 在构造函数中触发事件
        emit SimpleEvent("Contract deployed");
    }
    
    // 触发简单事件
    function triggerSimpleEvent(string memory message) public {
        emit SimpleEvent(message);
    }
    
    // 触发带索引的数字事件
    function triggerNumberEvent(uint256 number, string memory description) public {
        lastNumber = number;
        emit NumberEvent(number, description);
    }
    
    // 触发地址事件
    function triggerAddressEvent(address target) public {
        emit AddressEvent(msg.sender, target);
    }
    
    // 触发复杂事件
    function triggerComplexEvent(
        uint256 value,
        string memory data,
        bytes32 hash,
        bool status
    ) public {
        emit ComplexEvent(msg.sender, value, data, hash, status);
    }
    
    // 执行操作并记录事件
    function performOperation(string memory operationType, bytes memory data) public {
        emit Operation(msg.sender, operationType, block.timestamp, data);
    }
    
    // 多个操作组合示例
    function multiEventOperation(uint256 value, string memory message) public {
        // 触发多个事件
        emit SimpleEvent(message);
        emit NumberEvent(value, message);
        emit AddressEvent(msg.sender, address(this));
        
        lastNumber = value;
    }
}