---
name: pybind-maintainer
description: Use this skill when maintaining this repository's C API, pybind11 wrapper, native hello_world executable, or hello_native Python extension; especially for changes touching hello.h, hello.c, hello_world.c, hello_native.cpp, Makefile, build artifacts, or native/Python interface tests.
---

# Pybind Maintainer

## Scope

This repository exposes a small C API through both a native executable and a pybind11 Python module. Keep the C API, native interface, and Python interface aligned.

## Workflow

1. Inspect the C API first:
   - Read `hello.h` for public declarations and C++ linkage guards.
   - Read `hello.c` for implementation behavior.
   - Read `hello_world.c` for native executable expectations.
   - Treat public C API changes as intentional contract changes; do not make them silently.

2. Maintain the pybind11 wrapper:
   - Read `hello_native.cpp` and mirror the public C behavior without duplicating C logic.
   - Preserve the module name `hello_native` unless the user explicitly requests an API change.
   - Keep Python-facing names stable unless the user approves a public Python API change.

3. Build correctly:
   - Use `make` to build both `hello_world` and the Python module.
   - Do not hard-code Python include paths. Use `python3 -m pybind11 --includes` or the Makefile's `PYBIND11_INCLUDES`.
   - Detect the Python extension suffix dynamically with `python3-config --extension-suffix` or the Makefile's `EXT_SUFFIX`; do not assume a fixed `.so` filename.

4. Test both interfaces:
   - Run `./hello_world` for the native executable.
   - Run `python3 hello.py` and/or `python3 -c 'import hello_native; print(hello_native.hello())'` for the Python module.
   - If behavior changes, verify native and Python outputs remain consistent.

5. Clean generated artifacts when appropriate:
   - Use `make clean` to remove `hello_world`, object files, and `hello_native$(python3-config --extension-suffix)`.
   - Do not remove unrelated files or modify files outside this repository.

6. Review before completion:
   - Run `git status --short`.
   - Run `git diff -- . ':!*.o' ':!hello_world' ':!hello_native*.so'` when source changes were made.
   - Report what changed, what was tested, and any generated artifacts left in the worktree.

## Guardrails

- Do not install packages without explicit user approval.
- Do not modify files outside this repository.
- Do not silently change the public C API or Python API.
- Do not commit changes automatically.
