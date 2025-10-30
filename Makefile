# Define the executable name variable
EXECUTABLE_NAME = my_program

# Generate a random filename using shell command (in current directory)
RANDOM_FILE := $(shell mktemp --suffix=.txt --tmpdir=. 2>/dev/null || mktemp -t tmp.XXXXXX.txt)

# Default target
all:
	@echo "Executable name is: $(EXECUTABLE_NAME)"
	@echo "Random filename is: $(RANDOM_FILE)"
	@echo "$(EXECUTABLE_NAME)" > $(RANDOM_FILE)
	@echo "Executable name saved to: $(RANDOM_FILE)"

# Clean up generated files
clean:
	@rm -f tmp.*.txt
	@echo "Cleaned up temporary files"