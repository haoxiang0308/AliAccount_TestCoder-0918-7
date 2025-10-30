# Define variable for executable name
EXECUTABLE_NAME = my_program

# Default target
all:
	@echo "Executable name is: $(EXECUTABLE_NAME)"

# Target to save executable name to random file
save-random:
	@RANDOM_FILE=$$(mktemp --suffix=.txt); \
	echo "$(EXECUTABLE_NAME)" > $$RANDOM_FILE; \
	echo "Saved executable name to random file: $$RANDOM_FILE"

# Clean target to remove generated files
clean:
	@rm -f *tmp.txt *.tmp *.temp 2>/dev/null || true