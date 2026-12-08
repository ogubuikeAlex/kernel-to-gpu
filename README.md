# Kernel to GPU

Kernel to GPU is the code companion to my content series of the same name. The series explains what happens beneath AI and GPU abstractions, starting from how a single neuron learns and ending with hand-written CUDA kernels that are measured against vendor libraries. Every folder in this repository holds the code behind one topic from the series, so a reader can run the exact code that a video or article talks about.

The repository started life as a backpropagation exercise called "Low level Neural Network Training", which showed how a neural network learns. That work still lives here in the `backpropagation` folder, and that backpropagation work is now the first step of a longer path toward GPU programming.

## Who this repository is for

This repository is for software engineers who use AI tools and libraries every day and want to understand what those tools do underneath. You do not need to know CUDA to start. You should be comfortable reading Python, and for the later folders you should be able to read basic C.

## What the repository contains today

| Folder | Language | What the folder contains today | Status |
| --- | --- | --- | --- |
| [`backpropagation`](backpropagation/README.md) | Python (Jupyter) | A small automatic differentiation engine built from scratch, which computes gradients through a neuron by hand and then automatically, and a check of those gradients against PyTorch. | Working, with a single neuron and no training loop yet |
| [`dot_product`](dot_product/README.md) | C | A dot product function in plain C with error codes for missing arrays and arrays of different lengths. | Working CPU version |
| [`kernels`](kernels/README.md) | CUDA C | A first CUDA kernel that adds two vectors on the GPU, with the memory copies between the CPU and the GPU written out by hand. | First kernel, not yet tested or benchmarked |

## Where the repository is going

Everything in this section is planned and actively being built.

1. **Finish the neuron to network story.** The `backpropagation` folder will grow from a single neuron into a small multi-layer network with a training loop, so that the folder shows a network actually learning.
2. **Take the dot product from CPU to GPU.** The `dot_product` folder will gain a timed CPU baseline and a CUDA version that uses a parallel reduction, because the dot product is the building block of matrix multiplication.
3. **Project 1: memory-bound kernels (target: mid January 2027).** The `kernels` folder will hold simple kernels such as vector add, scaling and reductions. Each kernel will be checked against a CPU reference and measured as a percentage of the GPU's peak memory bandwidth.
4. **Project 2: the matrix multiplication ladder (target: mid February 2027).** A series of matrix multiplication kernels will start from a naive version and improve step by step with tiling and shared memory. Each step will be benchmarked against cuBLAS, NVIDIA's own matrix multiplication library.
5. **Triton (planned for February to March 2027).** Some of the same kernels will be rewritten in Triton, a Python language for writing GPU kernels, to compare the effort and the speed against CUDA.
6. **Project 3: an inference benchmark harness (target: mid March 2027).** A small tool will measure the latency and throughput of running a model, so that the lessons from the kernels connect back to real AI workloads.

Every benchmarked project will follow the same rules: the README will state the GPU used, the input sizes, how correctness was checked against a reference, and the measured results.

## How to run the code

Each folder README explains how to run the code in that folder. In short, you need the following tools:

- **Python 3 with Jupyter** to open the notebooks in `backpropagation`. The notebooks install matplotlib, graphviz and PyTorch with pip, and the graph drawings also need the Graphviz program installed on your computer.
- **A C compiler** such as gcc or clang to build the code in `dot_product`.
- **An NVIDIA GPU and the CUDA Toolkit** to build the code in `kernels` with `nvcc`.

## About the series

Kernel to GPU is a series of talking-head videos, Shorts and articles. Each topic in the series will link to the folder in this repository that holds its code.
