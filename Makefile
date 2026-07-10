CC = cc
CXX = c++
CFLAGS = -Wall -Wextra -std=c11
CXXFLAGS = -Wall -Wextra -std=c++17 -fPIC
TARGET = hello_world
PYTHON = python3
PYBIND11_INCLUDES = $(shell $(PYTHON) -m pybind11 --includes)
EXT_SUFFIX = $(shell python3-config --extension-suffix)
PY_MODULE = hello_native$(EXT_SUFFIX)
OBJS = hello_world.o hello.o
PY_OBJS = hello_native.o hello.pic.o

all: $(TARGET) $(PY_MODULE)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

hello_world.o: hello_world.c hello.h
	$(CC) $(CFLAGS) -c -o $@ hello_world.c

hello.o: hello.c hello.h
	$(CC) $(CFLAGS) -c -o $@ hello.c

hello.pic.o: hello.c hello.h
	$(CC) $(CFLAGS) -fPIC -c -o $@ hello.c

hello_native.o: hello_native.cpp hello.h
	$(CXX) $(CXXFLAGS) $(PYBIND11_INCLUDES) -c -o $@ hello_native.cpp

$(PY_MODULE): $(PY_OBJS)
	$(CXX) -shared -o $@ $(PY_OBJS)

clean:
	rm -f $(TARGET) $(PY_MODULE) $(OBJS) $(PY_OBJS)

.PHONY: all clean
