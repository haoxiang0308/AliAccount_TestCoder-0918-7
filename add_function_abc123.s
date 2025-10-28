.section .text
.global add_numbers

# Function: add_numbers
# Parameters: two integers in registers %rdi and %rsi
# Returns: sum of the two integers in %rax
add_numbers:
    movq %rdi, %rax    # Move first argument to %rax
    addq %rsi, %rax    # Add second argument to %rax
    ret                # Return with result in %rax