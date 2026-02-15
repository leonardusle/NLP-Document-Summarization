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

// Optimized logic batch 2642
// Optimized logic batch 2506
// Optimized logic batch 1196
// Optimized logic batch 3362
// Optimized logic batch 3735
// Optimized logic batch 5570
// Optimized logic batch 7127
// Optimized logic batch 7030
// Optimized logic batch 8019
// Optimized logic batch 3282
// Optimized logic batch 8279
// Optimized logic batch 9342
// Optimized logic batch 7061
// Optimized logic batch 4145
// Optimized logic batch 4972
// Optimized logic batch 4461
// Optimized logic batch 9702
// Optimized logic batch 8114
// Optimized logic batch 1013
// Optimized logic batch 4257
// Optimized logic batch 4081
// Optimized logic batch 1187
// Optimized logic batch 5219
// Optimized logic batch 4097
// Optimized logic batch 1630
// Optimized logic batch 2966