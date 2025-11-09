# Gas优化分析

## 概述
本报告主要记录了Counter合约在多种测试条件下的Gas使用情况，并给出相应的优化建议

## Gas消耗情况

## Gas消耗对比

### 未优化编译器

| 操作 | Counter (基础版本) |OptimizedCounterV1 | OptimizedCounterV2 | OptimizedCounterV3 |
|------|-------------------|-------------------|-------------------|-------------------|
| increment() | 31659 | 31512 | 31492 | 31513 |
| decrement() | 31713 | 31570 | 31549 | 31570 |
| 自定义异常 | 46681 | N/A | N/A | 46266 |N/A|
| calculateIncrement() (纯函数) | N/A | N/A | 6263 | N/A |
| calculateDecrement() (纯函数) | N/A | N/A | 6243 | N/A |

### 优化编译器
| 操作 | Counter (基础版本) |OptimizedCounterV1 | OptimizedCounterV2 | OptimizedCounterV3 |
|------|-------------------|-------------------|-------------------|-------------------|
| increment() | 31614 | 31503 | 31483 | 31504 |
| decrement() | 31665 | 31572 | 31551 | 31572 |
| 自定义异常 | 45814 | N/A | N/A | 45991 |N/A|
| calculateIncrement() (纯函数) | N/A | N/A | 5503 | N/A |
| calculateDecrement() (纯函数) | N/A | N/A | 5470 | N/A |

### Gas节省统计
| 操作 | increment() |decrement() | 
|------|-------------------|-------------------|
| 使用unchecked块 | -147 | -143 |
| 使用pure计算函数 | -25396 | -25470 |
| 使用自定义错误 | N/A | -415 |
| 编译器优化 | -45 | -48 |


## 优化策略分析

### 1. 编译器优化
##### 实施方式
```
[profile.default]
optimizer = true
optimizer_runs = 200
```
在foundry.toml中，添加optimizer配置

##### 效果
所有函数都有影响，但是影响较小，Gas节省有限

### 2. 使用unchecked块
##### 实现方式
在increment()和decrement()函数中使用了unchecked块；由于我们知道计数器的值不太可能达到uint256的最大值，因此可以安全地跳过溢出检查，从而节省Gas

##### 效果
平均节省Gas在140-150

### 3. 添加pure计算函数
##### 实现方式
添加了calculateIncrement()和calculateDecrement()这两个pure函数，在不改变合约状态的情况下执行计算

##### 效果
* 节省大量Gas
* 局限：适用于只需要计算结果而不需要更新状态的场景

### 4. 使用自定义错误
##### 实现方式
使用自定义错误NumberMustBeGreaterThanZero()替换了原来的require()语句
##### 效果
自定义错误比字符串错误消息更节省Gas，因为它们不需要存储错误消息字符串
