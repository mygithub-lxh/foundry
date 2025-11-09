// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

// 优化版本1：使用unchecked块进行算术运算
contract OptimizedCounterV1 {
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
}
