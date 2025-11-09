// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

// 优化版本3：使用自定义错误减少Gas消耗
contract OptimizedCounterV3 {
    uint256 public number;

    // 定义自定义错误以减少Gas消耗
    error NumberMustBeGreaterThanZero();

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        unchecked {
            number++;
        }
    }

    function decrement() public {
        if (number == 0) revert NumberMustBeGreaterThanZero();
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