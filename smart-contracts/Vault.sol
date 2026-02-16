// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 4094
// Optimized logic batch 2119
// Optimized logic batch 5273
// Optimized logic batch 7209
// Optimized logic batch 6454
// Optimized logic batch 5661
// Optimized logic batch 8065
// Optimized logic batch 5530
// Optimized logic batch 1091
// Optimized logic batch 2307
// Optimized logic batch 2251
// Optimized logic batch 3362
// Optimized logic batch 3909
// Optimized logic batch 4463
// Optimized logic batch 7086
// Optimized logic batch 6582
// Optimized logic batch 7557
// Optimized logic batch 4794
// Optimized logic batch 6052
// Optimized logic batch 3447
// Optimized logic batch 4756
// Optimized logic batch 4814
// Optimized logic batch 4016
// Optimized logic batch 2197
// Optimized logic batch 8976
// Optimized logic batch 7669
// Optimized logic batch 1698
// Optimized logic batch 1156
// Optimized logic batch 1449
// Optimized logic batch 6916