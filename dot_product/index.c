#include <stdio.h>
#include <stddef.h>

typedef enum {
	DOT_SUCCESS,
	DOT_NULL_ARRAY,
	DOT_INVALID_LENGTH,
	DOT_UNEQUAL_LENGTH
} DotStatus;

typedef struct {
	float dot_product;
	DotStatus status;
} Result;

Result dot_product(const float *arr1, size_t len_arr_1, const float *arr2, size_t len_arr_2);

#define ARRAY_LENGTH(arr) sizeof(arr)/sizeof(arr[0])

int main(void){
	float arr1[] = {0.8, 0.9, 1.2, 7.8, 8, 9, 7};
	float arr2[] = {0.0, 0, 0};
	
	size_t len1 = ARRAY_LENGTH(arr1);
	size_t len2 = ARRAY_LENGTH(arr2);
	
	Result result;
	
	if (len1 < 1 || len2 < 1) {
		result.dot_product = 0.0f;
		result.status = DOT_INVALID_LENGTH;
	} else {
		result = dot_product(arr1, len1, arr2, len2);
	}
	
	switch (result.status)
	{
		case DOT_NULL_ARRAY:
			printf("Error: Null Array Passed In\n");
			break;
		case DOT_INVALID_LENGTH:
			printf("Error: Invalid Length Passed\n");
			break;
		case DOT_UNEQUAL_LENGTH:
			printf("Error: Arrays Passed Are Unequal In Length\n");
			break;
		case DOT_SUCCESS:
			printf("Success: Dot Product Is: %.2f\n", result.dot_product);
			break;
		default:
			printf("Error: Invalid Result");
			break;
	}
	
	return 0;
}

/*
Write a C function that takes two float arrays and their
length and returns their dot product, and call it from 
main with small arrays you fill yourself
*/

Result dot_product(const float *arr1, size_t len_arr_1, const float *arr2, size_t len_arr_2)
{	
	Result res = { 0.0, DOT_SUCCESS};
	
	if (arr1 == NULL || arr2 == NULL){
		res.status = DOT_NULL_ARRAY;
		return res;
	}
	
	if (len_arr_1 != len_arr_2){
		res.status = DOT_UNEQUAL_LENGTH;
		return res;
	}
	
	size_t counter;
	float running_sum = 0.0;
	
	for (counter = 0; counter < len_arr_1; counter++) 
	{	
		running_sum += arr1[counter] * arr2[counter];
	}

	res.dot_product = running_sum;
	
	return res;
}
