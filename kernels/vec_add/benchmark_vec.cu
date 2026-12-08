%%writefile benchmark.cu
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <math.h>
#include <stddef.h>

void vec_add_cpu(float* a, float* b, float* c, int n)
{
    int i;

    for (i = 0; i < n; i++){
        c[i] = a[i] + b[i];
    }
}

__global__
void vec_add_gpu(float* A, float* B, float* C, int n)
{
    int index = threadIdx.x + (blockDim.x * blockIdx.x);

    if (index < n) {
        C[index] = A[index] + B[index];
    }
}

void benchmark_gpu_vecadd (int n, float cpu_ms)
{
    size_t size = n * sizeof(float);
    float *h_A = (float*)malloc(size);
    float *h_B = (float*)malloc(size);
    float *h_C = (float*)malloc(size);

    for (int i = 0; i < n; i++) {
        h_A[i] = 1.0f;
        h_B[i] = 2.0f;
    }

    float *d_A, *d_B, *d_C;
    cudaMalloc((void**)&d_A, size);
    cudaMalloc((void**)&d_B, size);
    cudaMalloc((void**)&d_C, size);

    cudaEvent_t start_total, stop_total, start_kernel, stop_kernel;
    cudaEventCreate(&start_total);
    cudaEventCreate(&stop_total);
    cudaEventCreate(&start_kernel);
    cudaEventCreate(&stop_kernel);

    cudaEventRecord(start_total);

    cudaMemcpy(d_A, h_A, size, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, h_B, size, cudaMemcpyHostToDevice);

    int threads = 256;
    int blocks = (n + threads - 1) / threads;

    cudaEventRecord(start_kernel);
    vec_add_gpu<<<blocks, threads>>>(d_A, d_B, d_C, n);
    cudaEventRecord(stop_kernel);

    cudaMemcpy(h_C, d_C, size, cudaMemcpyDeviceToHost);

    cudaEventRecord(stop_total);
    cudaEventSynchronize(stop_total);

    float gpu_kernel_ms = 0, gpu_total_ms = 0;
    cudaEventElapsedTime(&gpu_kernel_ms, start_kernel, stop_kernel);
    cudaEventElapsedTime(&gpu_total_ms, start_total, stop_total);

    printf("Array size: %d elements\n", n);
    printf("GPU Kernel Only Time:   %.3f ms (%.1fx speedup)\n", gpu_kernel_ms, cpu_ms / gpu_kernel_ms);
    printf("GPU + Memcpy Time:      %.3f ms (%.1fx speedup)\n", gpu_total_ms, cpu_ms / gpu_total_ms);

    cudaEventDestroy(start_total);
    cudaEventDestroy(stop_total);
    cudaEventDestroy(start_kernel);
    cudaEventDestroy(stop_kernel);
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);
}

float benchmark_cpu_vecadd(int n)
{
    size_t size = n * sizeof(float);
    float *h_A = (float*)malloc(size);
    float *h_B = (float*)malloc(size);
    float *h_C = (float*)malloc(size);

    for (int i = 0; i < n; i++) {
        h_A[i] = 1.0f;
        h_B[i] = 2.0f;
    }

    clock_t cpu_start = clock();
    vec_add_cpu(h_A, h_B, h_C, n);
    clock_t cpu_end = clock();
    float cpu_ms = ((float)(cpu_end - cpu_start)/CLOCKS_PER_SEC) * 1000.0;

    printf("Array size: %d elements\n", n);
    printf("CPU Time:               %.3f ms\n", cpu_ms);

    free(h_A);
    free(h_B);
    free(h_C);

    return cpu_ms;
}

int main (void)
{
    int n = 10000000;
    float cpu_ms = benchmark_cpu_vecadd(n);
    benchmark_gpu_vecadd(n, cpu_ms);

    return 0;
}