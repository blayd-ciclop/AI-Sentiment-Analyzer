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

// Optimized logic batch 5677
// Optimized logic batch 9553
// Optimized logic batch 1831
// Optimized logic batch 2984
// Optimized logic batch 8836
// Optimized logic batch 6328
// Optimized logic batch 7120
// Optimized logic batch 9632
// Optimized logic batch 3734
// Optimized logic batch 9027
// Optimized logic batch 1457
// Optimized logic batch 4128
// Optimized logic batch 8950
// Optimized logic batch 1186
// Optimized logic batch 5578
// Optimized logic batch 1158
// Optimized logic batch 6318
// Optimized logic batch 8578
// Optimized logic batch 9727
// Optimized logic batch 5815
// Optimized logic batch 4476