#include <stdio.h>

__global__
void vec_add_kernel(float* A, float* B, float* C, int n)
{
    int index = threadIdx.x + (blockDim.x * blockIdx.x);

    if (index < n) {
        C[index] = A[index] + B[index];
    }
}

void vec_add(float* h_A, float* h_B, float* h_C, int n)
{
    int size = n * sizeof(float);
    float *d_A, *d_B, *d_C;

    cudaMalloc((void**)&d_A, size);
    cudaMalloc((void**)&d_B, size);
    cudaMalloc((void**)&d_C, size);

    cudaMemcpy(d_A, h_A, size, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, h_B, size, cudaMemcpyHostToDevice);

    vec_add_kernel<<<ceil(n/256.0), 256>>>(d_A, d_B, d_C, n);

    cudaMemcpy(h_C, d_C, size, cudaMemcpyDeviceToHost);

    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);

}

int main (void)
{   
    int n = 5;
    float d_A[] = {1.0, 2.0, 3.0, 4.0, 5.0}; 
    float d_B[] = {6.0, 7.0, 8.0, 9.0, 10.0}; 
    float d_C[5];

    vec_add(d_A, d_B, d_C, n); 

    for (int i = 0; i < n; i++) {
        printf("|%.1f| + |%.1f| = |%.1f|\n", d_A[i], d_B[i], d_C[i]);
    }
    return 0;
}
