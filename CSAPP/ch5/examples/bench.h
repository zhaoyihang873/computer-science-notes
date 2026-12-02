#ifndef BENCH_H
#define BENCH_H
/*
 * bench.h —— 配合 CSAPP 第 5 章自学用的最小计时工具。
 *
 * 用 rdtsc/rdtscp 读 CPU 的时间戳计数器，取多次重复里的"最小耗时"
 * 近似一次"干净"的执行（不受系统调度、缺页等偶发因素干扰），
 * 再除以处理的元素个数，就得到 CPE（cycles per element，书中 5.2 节的性能度量）。
 *
 * 注意：
 *   1. 不同 CPU、不同编译器版本、是否开启自动向量化，测出的绝对 CPE 都会不同；
 *      重点看"版本之间的相对差异"和"趋势"，而不是绝对数字本身。
 *   2. 现代 x86 的 TSC 频率和 CPU 实际运行频率可能不完全一致（睿频/节能），
 *      所以绝对的"每元素多少个周期"只是近似值。
 */
#include <stdint.h>

static inline uint64_t rdtsc(void)
{
	unsigned hi, lo;
	__asm__ __volatile__ ("cpuid\n\t rdtsc" : "=a"(lo), "=d"(hi) :: "%rbx",
		"%rcx");
	return ((uint64_t)hi << 32) | lo;
}

static inline uint64_t rdtscp(void)
{
	unsigned hi, lo;
	__asm__ __volatile__ ("rdtscp" : "=a"(lo), "=d"(hi) :: "%rcx");
	__asm__ __volatile__ ("cpuid" ::: "%rax","%rbx","%rcx","%rdx");
	return ((uint64_t)hi << 32) | lo;
}

#endif