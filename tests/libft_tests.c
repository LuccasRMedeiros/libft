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
#define STRS_LEN    16
	char hello_str[STRS_LEN] = "Hello World!";
	char compare[STRS_LEN];

	ft_bzero(hello_str, sizeof (hello_str));
	bzero(compare, sizeof (compare));
	TEST_ASSERT_EQUAL_MEMORY(hello_str, compare, STRS_LEN);
#undef STRS_LEN
}

int main(void)
{
	UNITY_BEGIN();
	RUN_TEST(test_if_ft_bzero_cleans_array);
	return UNITY_END();
}
