# XV6-RISC-V

## 1 构建与启动

### 1.1 环境准备

Win 上推荐使用 Ubuntu 24.04。

```bash
./scripts/setup-env.sh
```

脚本会自动检测 Ubuntu 版本，安装 RISC-V 工具链和构建依赖，并确保
`qemu-system-riscv64` 版本不低于 7.2 (可能失败)。

也可以手动检查环境：

```bash
riscv64-linux-gnu-gcc --version
qemu-system-riscv64 --version
make --version
python3 --version
```

如果 Makefile 未自动识别工具链，可以显式指定：

```bash
export TOOLPREFIX=riscv64-linux-gnu-
```

### 1.2 构建运行

```bash
# 可选清理
make clean

# 构建，默认调度策略为 RR
make -j"$(nproc)" TOOLPREFIX=riscv64-linux-gnu- SCHED_DEFAULT_POLICY=SCHED_RR

# 运行系统
make qemu TOOLPREFIX=riscv64-linux-gnu-
```

其中，`SCHED_DEFAULT_POLICY` 可指定为：

- SCHED_RR 默认轮转调度
- SCHED_STATIC_PRIORITY 静态优先级队列调度
- SCHED_MLFQ 三级反馈队列调度

也可以使用单 CPU 启动：

```bash
make qemu TOOLPREFIX=riscv64-linux-gnu- CPUS=1
```

运行测试：

```bash
./test-xv6.py -q usertests
```

退出 QEMU：

```text
Ctrl a + x
```
