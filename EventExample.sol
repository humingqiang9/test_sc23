// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录用户存款
    event Deposit(address indexed user, uint256 amount, uint256 timestamp);
    
    // 定义另一个事件，用于记录用户提款
    event Withdrawal(address indexed user, uint256 amount, uint256 timestamp);
    
    // 定义一个带多个参数的事件
    event Transfer(address indexed from, address indexed to, uint256 amount, string message);
    
    // 合约余额
    uint256 public contractBalance;
    
    // 存款函数 - 触发Deposit事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        contractBalance += msg.value;
        
        // 触发Deposit事件
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }
    
    // 提款函数 - 触发Withdrawal事件
    function withdraw(uint256 amount) public {
        require(amount > 0, "Withdrawal amount must be greater than 0");
        require(contractBalance >= amount, "Insufficient balance");
        
        contractBalance -= amount;
        
        // 触发Withdrawal事件
        emit Withdrawal(msg.sender, amount, block.timestamp);
        
        // 将资金发送给调用者
        payable(msg.sender).transfer(amount);
    }
    
    // 转账函数 - 触发Transfer事件
    function transfer(address to, uint256 amount, string memory message) public {
        require(amount > 0, "Transfer amount must be greater than 0");
        require(contractBalance >= amount, "Insufficient balance");
        require(to != address(0), "Invalid recipient address");
        
        contractBalance -= amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount, message);
    }
    
    // 获取合约余额
    function getBalance() public view returns (uint256) {
        return contractBalance;
    }
}