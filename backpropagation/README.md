# Backpropagation

This folder shows how a neural network learns, by building the gradient machinery from scratch in Python instead of relying on a library. Backpropagation is the method a network uses to work out how much each weight contributed to the final output, so that the network knows which way to adjust each weight. This folder is the "neuron" end of the Kernel to GPU series, and the folder explains the maths that the later GPU kernels will eventually speed up.

The approach follows Andrej Karpathy's micrograd lecture, which builds a tiny automatic differentiation engine one step at a time.

## What the folder contains today

### `index.ipynb`

This notebook builds the engine step by step, and each step fixes a limitation of the step before it.

1. **Slopes by nudging.** The notebook starts with a simple function, plots the function, and estimates a slope by nudging an input by a tiny amount and watching how much the output changes.
2. **The `Value` class.** A `Value` object wraps a single number and remembers which values and which operation (addition, multiplication or tanh) produced the number. Chaining `Value` objects together builds a graph of the whole calculation.
3. **Drawing the graph.** The functions `trace` and `draw_dot` use Graphviz to draw the calculation graph, showing each value's data and gradient.
4. **Gradients by hand.** The notebook works out every gradient manually with the chain rule, writes the derivation in comments, and checks each result with a numerical test (`validate_grad` and `validate_neuron`).
5. **A single neuron.** The notebook builds one neuron with two inputs, two weights, a bias and a tanh activation, and then works out the gradient of every part of the neuron by hand.
6. **Automatic gradients.** The `Value_Autograd` class gives each operation its own `_backward` function, so that each node can pass its gradient to the nodes that produced it.
7. **Full backpropagation from one call.** The `Value_Autograd_Backprop` class sorts the graph in topological order, so that a single call to `backward()` on the output fills in every gradient from the output back to the inputs.
8. **Fixing a gradient bug.** When the same value is used twice, for example in `a + a`, the earlier class overwrites the gradient instead of adding to it. The `Value_Autograd_BackpropFixed` class fixes the bug by accumulating gradients with `+=`. The class also adds subtraction, division, powers and the exponential function, so that tanh can be rebuilt from smaller operations and still give the same gradients.

### `pytorch_imp.ipynb`

This notebook repeats the same neuron in PyTorch and prints PyTorch's gradients, so that the gradients from the hand-built engine can be compared with the gradients from a real library. The notebook then starts a `Neuron` class that creates random weights and a random bias and runs one forward pass on a two-number input.

The notebook has one known issue. The second cell contains `import Value from .index`, which is not valid Python and fails when run. The notebook works if you skip that cell, because the next cells define the `Value_Autograd_BackpropFixed` class again.

## How to run the notebooks

1. Install Python 3 and Jupyter.
2. Install the Graphviz program on your computer so that the graph drawings render. The first cell of `index.ipynb` adds `C:\Program Files\Graphviz\bin` to the PATH, so change that path if Graphviz is installed somewhere else.
3. Open `index.ipynb` and run the cells from top to bottom. The first cell installs matplotlib and graphviz with pip.
4. Open `pytorch_imp.ipynb` and run the cells from top to bottom, skipping the broken import cell. The first cell installs PyTorch with pip.

## What this folder will become

Everything in this section is planned and not built yet.

- The single `Neuron` class will grow into a `Layer` class and a small multi-layer network.
- A loss function and a training loop will be added, so that the network can be trained on a tiny dataset and the loss can be seen going down.
- The repeated versions of the `Value` class may be moved into one Python file, so that both notebooks import the same final version instead of copying the class.
