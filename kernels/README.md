# Kernels

This folder holds CUDA kernels. A kernel is a function that runs on the GPU, where thousands of threads each run the same code on a different piece of the data at the same time. This folder is the "kernel" end of the Kernel to GPU series, and this folder is where most of the future work in this repository will happen.

## What the folder contains today

### `vec_add.cu`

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

You can simply run the `vec_add.ipynb` file on google collab


## What this folder will become

Everything in this section is planned and not built yet. The dates are targets from the GPU learning track and may move.

- **Error checking.** A small helper will check the result of every CUDA call, so that a failed memory copy or kernel launch is reported instead of being ignored silently.
- **Project 1: memory-bound kernels (target: mid January 2027).** The folder will hold simple kernels such as vector add, scaling and reductions, run on vectors with millions of elements. Each kernel will be checked against a CPU reference, and its speed will be reported as a percentage of the GPU's peak memory bandwidth.
- **Project 2: the matrix multiplication ladder (target: mid February 2027).** A series of matrix multiplication kernels will start from a naive version and improve step by step with tiling and shared memory, with each step benchmarked against cuBLAS.
- **Profiling.** Each optimisation will be backed by measurements from NVIDIA Nsight, so that every claimed speed-up is explained by what the profiler shows.

As the folder grows, the kernels may be split into one subfolder per project, and each subfolder will get its own README with results.
