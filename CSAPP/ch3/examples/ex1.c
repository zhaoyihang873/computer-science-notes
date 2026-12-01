long add3(long a, long b, long c)
{
	return a + b + c;
}

long scale(long x, long y)
{
	return x * 5 + y * 12 + 7;
}

long get(long *a, long i)
{
	return a[i];
}

void put(int *a, long i, int v)
{
	a[i] = v;
}

long absdiff(long x, long y)
{
	long r;
	if (x < y)
		r = y - x;
	else
		r = x - y;
	return r;
}

long sum_to(long n)
{
	long s = 0;
	for (long i = 1; i <= n; i++)
		s += i;
	return s;
}