# CS:APP Bomb Lab 自学指南

## 第一次运行

在 Ubuntu 终端中执行下面两行。程序按顺序读取六行，每行对应一关。输入错误会结束本次运行，可以随时重新开始。这份公开自学版已关闭成绩上报。

```bash
cd /home/zhao/computer-science-notes/CSAPP/lab2
./bomb my-answers.txt
```

`my-answers.txt` 初始为空。程序读完文件后会继续从键盘读入。每通过一关，就把你确认的那一行手动保存到这个文件里，下一次可以直接接着做。用 Linux 换行（LF），每行末尾按一次回车，包括最后一行。单独运行 `./bomb` 则从第一关开始，全部用键盘输入。

## 从哪里读起

| 文件 | 用途 |
| --- | --- |
| `bomblab.pdf` | 官方讲义。可先读实验目标和最后的调试提示。课程服务器、提交和扣分说明适用于课堂版本。 |
| `bomb.c` | 官方提供的主程序。沿着 `main` 看清读入、调用关卡和提示过关的顺序。 |
| `bomb` | 已编译的 Linux x86-64 可执行文件，包含各关实际逻辑，直接运行或交给 GDB。 |
| `README` | 官方包随附的实例说明。 |
| `my-answers.txt` | 你的作答区，每行只写输入，把推理另记在自己的笔记里。 |
| `solutions/` | 完成实验后再打开。中文逐关解析和可直接运行的参考输入都在里面。 |

## 第一次用 GDB

```bash
gdb -q ./bomb
```

在 `(gdb)` 提示符下逐条输入。星号让断点停在函数的第一条指令。

```gdb
set disassembly-flavor att
break *phase_1
break explode_bomb
run my-answers.txt
```

当终端显示实验欢迎词并等待输入时，输入一行你选的测试文本。停在 `phase_1` 后执行下面的命令，观察这行文本是怎样传给函数的。

```gdb
x/s $rdi
disassemble phase_1
display/i $pc
```

用 `ni` 执行一条指令并越过函数调用，用 `si` 进入调用，用 `info registers` 查看寄存器。需要区分某条跳转的两个方向时，先读它前面的比较，再看两个分支分别通向哪里。停在 `explode_bomb` 入口时用 `bt` 看是哪一关走到了这里，用 `run my-answers.txt` 重新开始。做下一关前可以用 `info breakpoints` 查看编号，再用 `disable 编号` 关闭已过关卡的断点。

只想静态阅读某一关时，可以在 shell 执行 `objdump -d --disassemble=phase_1 ./bomb`。每关试着记下三件事：函数从哪里取输入、什么条件通向失败、哪个观察能验证你推导出的条件。

[CMU 实验主页](https://csapp.cs.cmu.edu/3e/labs.html) · [官方自学包](https://csapp.cs.cmu.edu/3e/bomb.tar) · [官方讲义](https://csapp.cs.cmu.edu/3e/bomblab.pdf)
