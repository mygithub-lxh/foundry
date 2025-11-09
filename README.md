# Counter合约

## 合约功能
* increment：计数器加1
* decrement：计数器减1
* setNumber：设置计数器的值
* number：获取计数器的值

## Usage

### Build

```shell
forge build
```

### Test

```shell
forge test              # 运行所有测试
forge test --gas-report # 生成gas报告
```

### Format

```shell
forge fmt
```

### Gas Snapshots

```shell
forge snapshot  # 生成gas报告
```

### Anvil

```shell
anvil   # 启动一个本地测试环境
```

### Deploy

```shell
forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```


