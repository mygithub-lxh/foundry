// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

// 优化版本2：添加pure函数进行计算，减少状态变更
contract OptimizedCounterV2 {
    uint256 public number;

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        unchecked {
            number++;
        }
    }

    function decrement() public {
        require(number > 0, "number must be greater than 0");
        unchecked {
            number--;
        }
    }

    // 添加pure函数进行计算，避免状态变更
    function calculateIncrement(uint256 value) public pure returns (uint256) {
        unchecked {
            return value + 1;
        }
    }

    function calculateDecrement(uint256 value) public pure returns (uint256) {
        unchecked {
            return value - 1;
        }
    }
}