#include <stdio.h>

void vec_add(float* a, float* b, float* c, int n)
{
    int i;

    for (i = 0; i < n; i++){
        c[i] = a[i] + b[i];
    }
}

int main (void)
{   
    int n = 10,000,000;
    float d_A[] = {1.0, 2.0, 3.0, 4.0, 5.0}; 
    float d_B[] = {6.0, 7.0, 8.0, 9.0, 10.0}; 
    float d_C[5];

    vec_add(d_A, d_B, d_C, n); 

	int i;
    for (i = 0; i < n; i++) {
        printf("|%.1f| + |%.1f| = |%.1f|\n", d_A[i], d_B[i], d_C[i]);
    }
    return 0;
}
