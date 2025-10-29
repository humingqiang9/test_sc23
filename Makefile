# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
DEBUGFLAGS = -g -O0
RELEASEFLAGS = -O2
LDFLAGS = 
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) $(RELEASEFLAGS) -c $< -o $@

# Debug build target
debug: CXXFLAGS += $(DEBUGFLAGS)
debug: TARGET = main_debug
debug: $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $(TARGET) $(OBJECTS)
	@echo "Debug build completed"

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
	@echo "Cleaning build artifacts..."
	@rm -f $(OBJECTS) $(TARGET) main_debug
	@echo "Clean completed"

# Help target
help:
	@echo "Available targets:"
	@echo "  all     - Build the project (default)"
	@echo "  build   - Build the project"
	@echo "  debug   - Build with debug flags"
	@echo "  test    - Run tests"
	@echo "  clean   - Remove build artifacts"
	@echo "  help    - Show this help message"

.PHONY: all build debug test clean help