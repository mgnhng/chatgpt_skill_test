#include <pybind11/pybind11.h>

#include "hello.h"

namespace py = pybind11;

PYBIND11_MODULE(hello_native, m)
{
    m.def("hello", []() { return hello_message(); });
}
