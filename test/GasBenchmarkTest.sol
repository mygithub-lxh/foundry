// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";
import {OptimizedCounterV1} from "../src/OptimizedCounterV1.sol";
import {OptimizedCounterV2} from "../src/OptimizedCounterV2.sol";
import {OptimizedCounterV3} from "../src/OptimizedCounterV3.sol";

contract GasBenchmarkTest is Test {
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

    // 测试基础版本increment的Gas消耗
    function test_Gas_BaseIncrement() public {
        counter.increment();
    }

    function test_Gas_BaseDecrement() public {
        counter.decrement();
    }

    // 测试优化版本1的Gas消耗
    function test_Gas_OptimizedV1Increment() public {
        optimizedCounterV1.increment();
    }

    function test_Gas_OptimizedV1Decrement() public {
        optimizedCounterV1.decrement();
    }

    // 测试优化版本2的Gas消耗
    function test_Gas_OptimizedV2Increment() public {
        optimizedCounterV2.increment();
    }

    function test_Gas_OptimizedV2Decrement() public {
        optimizedCounterV2.decrement();
    }

    // 测试优化版本3的Gas消耗
    function test_Gas_OptimizedV3Increment() public {
        optimizedCounterV3.increment();
    }

    function test_Gas_OptimizedV3Decrement() public {
        optimizedCounterV3.decrement();
    }

    // 测试Pure函数的Gas消耗
    function test_Gas_PureIncrement() public view {
        optimizedCounterV2.calculateIncrement(10);
    }

    function test_Gas_PureDecrement() public view {
        optimizedCounterV2.calculateDecrement(10);
    }

    // 测试自定义错误的Gas消耗
    function test_Gas_CustomError() public {
        optimizedCounterV3.setNumber(0);
        try optimizedCounterV3.decrement() {
            fail();
        } catch {}
    }

    // 测试原生错误的Gas消耗
    function test_Gas_RequireError() public {
        counter.setNumber(0);
        try counter.decrement() {
            fail();
        } catch {}
    }
}