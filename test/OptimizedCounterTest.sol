// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";
import {OptimizedCounterV1} from "../src/OptimizedCounterV1.sol";
import {OptimizedCounterV2} from "../src/OptimizedCounterV2.sol";
import {OptimizedCounterV3} from "../src/OptimizedCounterV3.sol";

contract OptimizedCounterTest is Test {
    Counter public counter;
    OptimizedCounterV1 public optimizedCounterV1;
    OptimizedCounterV2 public optimizedCounterV2;
    OptimizedCounterV3 public optimizedCounterV3;

    function setUp() public {
        counter = new Counter();
        optimizedCounterV1 = new OptimizedCounterV1();
        optimizedCounterV2 = new OptimizedCounterV2();
        optimizedCounterV3 = new OptimizedCounterV3();
        
        counter.setNumber(10);
        optimizedCounterV1.setNumber(10);
        optimizedCounterV2.setNumber(10);
        optimizedCounterV3.setNumber(10);
    }

    // 测试基础版本
    function test_BaseIncrement() public {
        counter.increment();
        assertEq(counter.number(), 11);
    }

    function test_BaseDecrement() public {
        counter.decrement();
        assertEq(counter.number(), 9);
    }

    // 测试优化版本1
    function test_OptimizedV1Increment() public {
        optimizedCounterV1.increment();
        assertEq(optimizedCounterV1.number(), 11);
    }

    function test_OptimizedV1Decrement() public {
        optimizedCounterV1.decrement();
        assertEq(optimizedCounterV1.number(), 9);
    }

    // 测试优化版本2
    function test_OptimizedV2Increment() public {
        optimizedCounterV2.increment();
        assertEq(optimizedCounterV2.number(), 11);
    }

    function test_OptimizedV2Decrement() public {
        optimizedCounterV2.decrement();
        assertEq(optimizedCounterV2.number(), 9);
    }

    // 测试优化版本3
    function test_OptimizedV3Increment() public {
        optimizedCounterV3.increment();
        assertEq(optimizedCounterV3.number(), 11);
    }

    function test_OptimizedV3Decrement() public {
        optimizedCounterV3.decrement();
        assertEq(optimizedCounterV3.number(), 9);
    }

    // Pure函数测试
    function test_PureFunctions() public view{
        assertEq(optimizedCounterV2.calculateIncrement(10), 11);
        assertEq(optimizedCounterV2.calculateDecrement(10), 9);
        assertEq(optimizedCounterV3.calculateIncrement(10), 11);
        assertEq(optimizedCounterV3.calculateDecrement(10), 9);
    }

    // Gas消耗对比测试
    function test_GasConsumptionComparison() public {
        // 基础版本
        counter.increment();
        counter.decrement();
        
        // 优化版本1
        optimizedCounterV1.increment();
        optimizedCounterV1.decrement();
        
        // 优化版本2
        optimizedCounterV2.increment();
        optimizedCounterV2.decrement();
        
        // 优化版本3
        optimizedCounterV3.increment();
        optimizedCounterV3.decrement();
    }

    // Pure函数Gas消耗测试
    function test_GasConsumptionPureFunctions() public view{
        optimizedCounterV2.calculateIncrement(10);
        optimizedCounterV2.calculateDecrement(10);
        optimizedCounterV3.calculateIncrement(10);
        optimizedCounterV3.calculateDecrement(10);
    }
}