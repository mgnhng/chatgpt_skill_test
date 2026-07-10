# Hello World C Project

This is a minimal C project with both a native executable and a Python interface
implemented with pybind11. Both interfaces use the same small C API and produce
`Hello, World!`.

## Prerequisites

- A C compiler such as `cc`
- A C++ compiler such as `c++`
- `make`
- `python3`
- `python3-config`
- `pybind11` available to Python, so this command succeeds:

```sh
python3 -m pybind11 --includes
```

## Native Build

Run:

```sh
make
```

This builds the native executable and the Python extension module.

## Native Execution

Run:

```sh
./hello_world
```

## Python Extension Build

Run:

```sh
make
```

The Makefile uses `python3 -m pybind11 --includes` for include flags and
`python3-config --extension-suffix` to determine the generated module filename.

## Python Interface Execution

Run:

```sh
python3 hello.py
```

You can also import the extension directly:

```sh
python3 -c 'import hello_native; print(hello_native.hello())'
```

## Generated Files

Building creates:

- `hello_world`
- `hello_world.o`
- `hello.o`
- `hello.pic.o`
- `hello_native.o`
- `hello_native<python-extension-suffix>`

The exact Python extension suffix depends on the active Python installation.

## Cleanup

Run:

```sh
make clean
```
