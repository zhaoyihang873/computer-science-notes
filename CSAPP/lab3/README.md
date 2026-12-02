# CSAPP Performance Lab 自学入口

打开 [官方题目](perflab.pdf)，再编辑 [kernels.c](kernels.c) 里的 `rotate` 和 `smooth`。初始函数调用官方朴素实现，所以第一次运行就应该通过正确性检查。把这次的 CPE 记下来，作为后续修改的起点。

| 任务 | 正确结果 | 驱动计时的图像边长 |
| --- | --- | --- |
| `rotate` | 将方形 RGB 图像逆时针旋转 90°，写入 `dst` | 64、128、256、512、1024 |
| `smooth` | 输出像素的每个通道取周围 3×3 范围内有效像素的整数平均值，包括自身 | 32、64、128、256、512 |

原题约定边长为 32 的正整数倍。两个函数都要保留源图像。驱动还会用边长 96 的图像检查正确性，发现不匹配会列出一个出错像素。

## 开始实验

在 CLion 的 Meson 面板重新加载项目，选择 **perflab_driver**，在运行配置的程序参数中填 `-t`，即可看到各版本的结果。`-t` 允许保留模板里的示例队名。参考答案单独放在 `solutions/`，默认构建只编译你的练习版。

在 WSL 终端也可以复用 CLion 的构建目录。下面的命令均从项目根目录执行。

```sh
cd /home/zhao/computer-science-notes
meson compile -C buildDir perflab_driver
./buildDir/CSAPP/lab3/perflab_driver -t
```

每改一版就重新编译、运行一次。保留 `naive_rotate` 和 `naive_smooth` 方便对照。如要在一轮里比较多个尝试，在 `kernels.c` 的 `register_rotate_functions` 或 `register_smooth_functions` 中注册它们。只检查当前两个入口时可以直接运行下面的命令，Meson 会先编译改动。

```sh
meson test -C buildDir perflab --print-errorlogs
```

使用独立 Makefile 时，在实验目录执行 `make driver`，然后运行 `./driver -t`。给驱动加 `-g` 可只测两个当前入口，保留 `-t` 即可跳过队名检查。

## 怎么看结果

`Your CPEs` 是当前函数每处理一个像素平均花费的时间戳计数，越小越好。要衡量**本机**优化效果，在同一次运行中取相同尺寸的两行 `Your CPEs`，用朴素版除以自己的版本。例如从 12 降到 8，对应 1.5 倍。比较五个尺寸的整体结果时，取五个比值的几何平均。

驱动的 `Baseline CPEs` 来自随实验发布的 `config.h`，因此它打印的 `Speedup` 以课程旧机器为参照。记录本机数据时尽量保持编译选项和系统负载一致，重复几次观察波动。

## 文件与来源

- `kernels.c` 是官方练习模板，`defs.h` 定义像素、下标和内核接口。
- `driver.c` 负责逐像素校验和计时调度，`config.h` 保存课程历史基线，`clock.*` 和 `fcyc.*` 提供时间戳及重复采样。
- `README` 和 `perflab.pdf` 是随附英文说明与官方题目。自学版保留原始练习模板，并为原生 x86-64 WSL 调整了构建、时间戳读取、缓冲区对齐与初始化。正确性失败会传回非零退出状态。

课程公开提供自学包和题目。[CMU 实验主页](https://csapp.cs.cmu.edu/3e/labs.html) · [原始自学包](https://csapp.cs.cmu.edu/3e/perflab-handout.tar) · [原题 PDF](https://csapp.cs.cmu.edu/3e/perflab.pdf)
