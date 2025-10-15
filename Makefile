# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -f ./test_runner ]; then \
		./test_runner; \
	else \
		echo "No test runner found. Implement your tests here."; \
	fi

# Clean target
clean:
	rm -f *.o $(TARGET)
	@echo "Clean completed!"

# Additional target to remove test files as well
distclean: clean
	rm -f test_runner

.PHONY: all build test clean distclean