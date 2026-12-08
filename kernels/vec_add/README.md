# `vec_add`

## This folder contains:
- `vec_add.c`: vector addition in plain old C
- `vec_add.ipynb`: Notebook that holds vector addtion in CUDA C
- `benchmark_vecadd.cu`: Benchmark code for testing vector addition on CPU vs GPU

![alt text](benchmark.png)

## Description

![alt text](vec_add.png)

The file is a first CUDA program that adds two vectors of five numbers on the GPU. The program shows the full round trip that every CUDA program needs:

1. The `vec_add` function reserves memory on the GPU with `cudaMalloc`.
2. The function copies the two input vectors from the CPU to the GPU with `cudaMemcpy`.
3. The function launches `vec_add_kernel` with blocks of 256 threads, using enough blocks to cover every element.
4. Inside the kernel, each thread works out its own index from `threadIdx.x`, `blockDim.x` and `blockIdx.x`, checks that the index is inside the vector, and adds one pair of numbers.
5. The function copies the result back to the CPU and frees the GPU memory with `cudaFree`.

The `main` function prints each sum so that you can see the result. The program does not check CUDA calls for errors yet, and the program has not been benchmarked.


## How to build and run the code

You need an NVIDIA GPU and the CUDA Toolkit, which provides the `nvcc` compiler.

You can simply run the `vec_add.ipynb` or any of the other files as notbooks on google collab