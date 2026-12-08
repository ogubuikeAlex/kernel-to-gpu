# Dot product

This folder holds a dot product written in plain C. A dot product multiplies two lists of numbers pair by pair and adds up the results. Dot products sit inside almost every AI model, because a neuron's output is a dot product of its inputs and its weights, and a matrix multiplication is many dot products done at once. This folder is the bridge in the Kernel to GPU series between the Python neuron in the `backpropagation` folder and the CUDA kernels in the `kernels` folder.

## What the folder contains today

### `index.c`

The file defines a `dot_product` function that takes two float arrays and the length of each array, and returns a `Result` struct. The struct holds the dot product and a status code from the `DotStatus` enum, so that the caller can tell success apart from an error. The function reports three kinds of error:

- `DOT_NULL_ARRAY` is returned when either array pointer is `NULL`.
- `DOT_UNEQUAL_LENGTH` is returned when the two arrays have different lengths.
- `DOT_INVALID_LENGTH` is set in `main` when either array is empty.

The `main` function fills two small arrays, calls `dot_product`, and prints either the result or a message for the error. With the arrays currently in the file, the first array has seven numbers and the second array has three, so the program prints the error message for unequal lengths. Change the second array to seven numbers to see a successful result.

## How to build and run the code

```
gcc index.c -o dot_product
./dot_product
```

On Windows, the program file is called `dot_product.exe` instead.

## What this folder will become

Everything in this section is planned and not built yet.

- A timed CPU version will run the dot product on large arrays, so that later GPU versions have a baseline to beat.
- A CUDA version will split the work across many GPU threads and combine the partial sums with a parallel reduction.
- Each version will be checked against the CPU result, and the README will report the measured times and the GPU used.
