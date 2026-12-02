/*
 * combine.c —— 配合 CSAPP 第 5 章自学用的性能对比工具。
 *
 * 实现了书中 5.3-5.9 节一路优化的 combine1~combine4、循环展开、多累加器、
 * 重结合变换等版本，并用 bench.h 的 rdtsc 计时器measure 出每个版本的 CPE
 * （cycles per element）。所有数字都会因你的 CPU、编译器版本、是否自动向量化
 * 而不同——重点是观察"版本之间的相对差异"，而不是复刻书中的具体数字。
 *
 * 编译建议（先关掉自动向量化，这样看到的差异纯粹来自你手动做的变换）：
 *     gcc -O1 -fno-tree-vectorize -o combine combine.c
 *     ./combine 200000 300        # 200000 个元素，每个版本重复跑 300 次取最快
 *
 * 想看编译器自动向量化能帮你到什么程度，把 -fno-tree-vectorize 去掉，
 * 或者直接用 -O2 / -O3（默认开启向量化）重新编译对比。
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "bench.h"

typedef long data_t;

/* ---- 书中同款的向量数据结构：长度 + 指向数据的指针 ---- */
typedef struct {
	long len;
	data_t *data;
} vec_rec, *vec_ptr;

vec_ptr new_vec(long len)
{
	vec_ptr v = malloc(sizeof(vec_rec));
	v->len = len;
	v->data = calloc(len, sizeof(data_t));
	return v;
}

long vec_length(vec_ptr v)
{
	return v->len;
}

data_t *get_vec_start(vec_ptr v)
{
	return v->data;
}

int get_vec_element(vec_ptr v, long idx, data_t *dest)
{
	if (idx < 0 || idx >= v->len)
		return 0;
	*dest = v->data[idx];
	return 1;
}

#define IDENT 0
#define OP +

/* combine1：最朴素的写法——循环条件里每次都调用 vec_length，
 *           循环体里每次都调用 get_vec_element（有边界检查的函数调用）。 */
void combine1(vec_ptr v, data_t *dest)
{
	long i;
	*dest = IDENT;
	for (i = 0; i < vec_length(v); i++) {
		data_t val;
		get_vec_element(v, i, &val);
		*dest = *dest OP val;
	}
}

/* combine2：代码移动——把 vec_length(v) 的结果缓存到局部变量，搬出循环条件。 */
void combine2(vec_ptr v, data_t *dest)
{
	long i;
	long length = vec_length(v);
	*dest = IDENT;
	for (i = 0; i < length; i++) {
		data_t val;
		get_vec_element(v, i, &val);
		*dest = *dest OP val;
	}
}

/* combine3：减少过程调用——直接用 get_vec_start 拿到数组指针，
 *           不再每个元素都调用一次带边界检查的 get_vec_element。 */
void combine3(vec_ptr v, data_t *dest)
{
	long i;
	long length = vec_length(v);
	data_t *data = get_vec_start(v);
	*dest = IDENT;
	for (i = 0; i < length; i++) {
		*dest = *dest OP data[i];
	}
}

/* combine4：消除不必要的内存引用——累加到一个局部变量里，循环结束才写一次 *dest。
 *           （combine3 每次循环都读写 *dest，编译器因为"*dest 可能和 data 重叠"
 *            这种别名可能性，不敢把 *dest 一直放在寄存器里，必须老实地每次读写内存。） */
void combine4(vec_ptr v, data_t *dest)
{
	long i;
	long length = vec_length(v);
	data_t *data = get_vec_start(v);
	data_t acc = IDENT;
	for (i = 0; i < length; i++) {
		acc = acc OP data[i];
	}
	*dest = acc;
}

/* unroll2x1：2 路循环展开，但仍然只用一个累加器——对 CPE 几乎没有额外帮助
 *            （关键依赖链的长度没有变短，只是减少了循环控制指令的占比）。 */
void unroll2x1(vec_ptr v, data_t *dest)
{
	long i;
	long length = vec_length(v);
	long limit = length - 1;
	data_t *data = get_vec_start(v);
	data_t acc = IDENT;
	for (i = 0; i < limit; i += 2) {
		acc = (acc OP data[i]) OP data[i + 1];
	}
	for (; i < length; i++)
		acc = acc OP data[i];
	*dest = acc;
}

/* unroll2x2：2 路展开 + 2 个独立累加器——两条依赖链可以并行推进，
 *            对延迟型运算（如乘法）效果显著，对已经吞吐量受限的加法效果有限。 */
void unroll2x2(vec_ptr v, data_t *dest)
{
	long i;
	long length = vec_length(v);
	long limit = length - 1;
	data_t *data = get_vec_start(v);
	data_t acc0 = IDENT, acc1 = IDENT;
	for (i = 0; i < limit; i += 2) {
		acc0 = acc0 OP data[i];
		acc1 = acc1 OP data[i + 1];
	}
	for (; i < length; i++)
		acc0 = acc0 OP data[i];
	*dest = acc0 OP acc1;
}

/* unroll4x4：4 路展开 + 4 个独立累加器。 */
void unroll4x4(vec_ptr v, data_t *dest)
{
	long i;
	long length = vec_length(v);
	long limit = length - 3;
	data_t *data = get_vec_start(v);
	data_t acc0 = IDENT, acc1 = IDENT, acc2 = IDENT, acc3 = IDENT;
	for (i = 0; i < limit; i += 4) {
		acc0 = acc0 OP data[i];
		acc1 = acc1 OP data[i + 1];
		acc2 = acc2 OP data[i + 2];
		acc3 = acc3 OP data[i + 3];
	}
	for (; i < length; i++)
		acc0 = acc0 OP data[i];
	*dest = (acc0 OP acc1) OP (acc2 OP acc3);
}

/* 展开度更高的版本：用来观察"寄存器溢出"导致性能不升反降的拐点（5.11.1 节）。 */
#define MAKE_UNROLL_N(N, NAME) \
void NAME(vec_ptr v, data_t *dest) { \
    long i; \
    long length = vec_length(v); \
    long limit = length - (N - 1); \
    data_t *data = get_vec_start(v); \
    data_t acc[N]; \
    for (int k = 0; k < N; k++) acc[k] = IDENT; \
    for (i = 0; i < limit; i += N) { \
        for (int k = 0; k < N; k++) acc[k] = acc[k] OP data[i + k]; \
    } \
    for (; i < length; i++) acc[0] = acc[0] OP data[i]; \
    data_t r = IDENT; \
    for (int k = 0; k < N; k++) r = r OP acc[k]; \
    *dest = r; \
}
MAKE_UNROLL_N(8, unroll8x8)
MAKE_UNROLL_N(16, unroll16x16)
MAKE_UNROLL_N(32, unroll32x32)

/* ---------------- 乘法版本：延迟更长的运算，更能体现多累加器/重结合的收益 ---------------- */
#define OPM *

void combine4_mul(vec_ptr v, data_t *dest)
{
	long i, length = vec_length(v);
	data_t *data = get_vec_start(v);
	data_t acc = 1;
	for (i = 0; i < length; i++)
		acc = acc OPM data[i];
	*dest = acc;
}

/* 展开但未"重结合"：acc = (acc*x[i])*x[i+1]，经过 acc 的依赖链长度没有缩短。 */
void unroll2x1_mul_nonassoc(vec_ptr v, data_t *dest)
{
	long i, length = vec_length(v), limit = length - 1;
	data_t *data = get_vec_start(v);
	data_t acc = 1;
	for (i = 0; i < limit; i += 2)
		acc = (acc OPM data[i]) OPM data[i + 1];
	for (; i < length; i++)
		acc = acc OPM data[i];
	*dest = acc;
}

/* 重结合：acc = acc*(x[i]*x[i+1])，x[i]*x[i+1] 不依赖 acc，可以独立于前一轮并行算。 */
void unroll2x1_mul_reassoc(vec_ptr v, data_t *dest)
{
	long i, length = vec_length(v), limit = length - 1;
	data_t *data = get_vec_start(v);
	data_t acc = 1;
	for (i = 0; i < limit; i += 2)
		acc = acc OPM (data[i] OPM data[i + 1]);
	for (; i < length; i++)
		acc = acc OPM data[i];
	*dest = acc;
}

void unroll2x2_mul(vec_ptr v, data_t *dest)
{
	long i, length = vec_length(v), limit = length - 1;
	data_t *data = get_vec_start(v);
	data_t acc0 = 1, acc1 = 1;
	for (i = 0; i < limit; i += 2) {
		acc0 = acc0 OPM data[i];
		acc1 = acc1 OPM data[i + 1];
	}
	for (; i < length; i++)
		acc0 = acc0 OPM data[i];
	*dest = acc0 OPM acc1;
}

void unroll4x4_mul(vec_ptr v, data_t *dest)
{
	long i, length = vec_length(v), limit = length - 3;
	data_t *data = get_vec_start(v);
	data_t acc0 = 1, acc1 = 1, acc2 = 1, acc3 = 1;
	for (i = 0; i < limit; i += 4) {
		acc0 = acc0 OPM data[i];
		acc1 = acc1 OPM data[i + 1];
		acc2 = acc2 OPM data[i + 2];
		acc3 = acc3 OPM data[i + 3];
	}
	for (; i < length; i++)
		acc0 = acc0 OPM data[i];
	*dest = (acc0 OPM acc1) OPM (acc2 OPM acc3);
}

typedef void (*combine_fn)(vec_ptr, data_t *);

typedef struct {
	const char *name;
	combine_fn f;
} named_fn;

double measure_cpe(combine_fn f, vec_ptr v, int reps)
{
	data_t dest;
	f(v, &dest); /* 预热一次，避免把冷启动/缺页计入 */
	uint64_t best = (uint64_t)-1;
	for (int r = 0; r < reps; r++) {
		uint64_t t0 = rdtsc();
		f(v, &dest);
		uint64_t t1 = rdtscp();
		uint64_t d = t1 - t0;
		if (d < best)
			best = d;
	}
	return (double)best / v->len;
}

static void run_group(const char *title, named_fn *tests,
                      int ntests, vec_ptr v, int reps)
{
	printf("%s\n", title);
	for (int i = 0; i < ntests; i++) {
		double cpe = measure_cpe(tests[i].f, v, reps);
		printf("  %-38s CPE = %.3f\n", tests[i].name, cpe);
	}
	printf("\n");
}

int main(int argc, char **argv)
{
	long n = argc > 1 ? atol(argv[1]) : 200000;
	int reps = argc > 2 ? atoi(argv[2]) : 300;
	vec_ptr v = new_vec(n);
	srand(12345);
	for (long i = 0; i < n; i++)
		v->data[i] = (rand() % 3) + 1; /* 1..3，加法/乘法都不容易出问题 */

	printf("n=%ld reps=%d\n\n", n, reps);

	named_fn add_tests[] = {
		{ "combine1    (每次循环都调用两个函数)", combine1 },
		{ "combine2    (代码移动：长度只算一次)", combine2 },
		{ "combine3    (消除 get_vec_element 调用)", combine3 },
		{ "combine4    (消除对 *dest 的内存引用)", combine4 },
		{ "unroll2x1   (2路展开，仍是1个累加器)", unroll2x1 },
		{ "unroll2x2   (2路展开，2个独立累加器)", unroll2x2 },
		{ "unroll4x4   (4路展开，4个独立累加器)", unroll4x4 },
		{ "unroll8x8   (8个累加器，可能开始寄存器溢出)", unroll8x8 },
		{ "unroll16x16 (16个累加器，大概率寄存器溢出)", unroll16x16 },
		{ "unroll32x32 (32个累加器，明显寄存器溢出)", unroll32x32 },
	};
	run_group("==== 整数加法（OP = +，延迟短、吞吐量高） ====", add_tests,
	          sizeof(add_tests) / sizeof(add_tests[0]), v, reps);

	named_fn mul_tests[] = {
		{ "combine4_mul            (1个累加器)", combine4_mul },
		{ "unroll2x1_mul_nonassoc  (展开但未重结合)", unroll2x1_mul_nonassoc },
		{ "unroll2x1_mul_reassoc   (重结合变换)", unroll2x1_mul_reassoc },
		{ "unroll2x2_mul           (2个累加器)", unroll2x2_mul },
		{ "unroll4x4_mul           (4个累加器)", unroll4x4_mul },
	};
	run_group("==== 整数乘法（OP = *，延迟长，更能体现并行累加器/重结合的收益） ====",
	          mul_tests, sizeof(mul_tests) / sizeof(mul_tests[0]), v, reps);

	return 0;
}