#include "unity.h"
#include "libft.h"
#include <string.h>

void setUp(void)
{
	return ;
}

void tearDown(void)
{
	return ;
}

void test_if_ft_bzero_cleans_array(void)
{
	const size_t strs_len = 16 * sizeof (char);
	char hello_str[strs_len] = "Hello World!";
	char compare[strs_len];

	ft_bzero(hello_str, sizeof strs_len);
	bzero(compare, strs_len);
	TEST_ASSERT_EQUAL_MEMORY(hello_str, compare, strs_len);
}

int main(void)
{
	UNITY_BEGIN();
	RUN_TEST(test_if_ft_bzero_cleans_array);
	return UNITY_END();
}
