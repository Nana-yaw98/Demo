# Assembly Calculator (64-bit)

A comprehensive calculator written in 64-bit x86 assembly language for Linux systems. This calculator provides basic arithmetic operations, factorial calculation, and binary/decimal conversions.

## Features

1. **Basic Arithmetic Operations**
   - Addition
   - Subtraction
   - Multiplication
   - Division (with division by zero protection)

2. **Advanced Operations**
   - Factorial calculation
   - Decimal to Binary conversion
   - Binary to Decimal conversion

3. **User-Friendly Interface**
   - Interactive menu system
   - Error handling for invalid inputs
   - Clear prompts and result display

## Prerequisites

- Linux x86_64 system
- NASM (Netwide Assembler)
- GNU ld (linker)

### Installing Prerequisites

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install nasm
```

**CentOS/RHEL/Fedora:**
```bash
# CentOS/RHEL
sudo yum install nasm

# Fedora
sudo dnf install nasm
```

## Building the Calculator

1. **Using the build script (recommended):**
   ```bash
   ./build.sh
   ```

2. **Manual compilation:**
   ```bash
   # Assemble the source code
   nasm -f elf64 calculator.asm -o calculator.o
   
   # Link the object file
   ld calculator.o -o calculator
   
   # Clean up
   rm calculator.o
   ```

## Running the Calculator

```bash
./calculator
```

## Usage Guide

When you run the calculator, you'll see a menu with the following options:

```
=== ASSEMBLY CALCULATOR (64-bit) ===
1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Factorial
6. Decimal to Binary
7. Binary to Decimal
8. Exit
Choose operation (1-8):
```

### Operation Examples

**Basic Arithmetic (Options 1-4):**
- Enter the option number (1-4)
- Input the first number when prompted
- Input the second number when prompted
- View the result

**Factorial (Option 5):**
- Enter option 5
- Input a positive integer
- View the factorial result

**Decimal to Binary (Option 6):**
- Enter option 6
- Input a decimal number
- View the 64-bit binary representation

**Binary to Decimal (Option 7):**
- Enter option 7
- Input a binary number (using only 0s and 1s)
- View the decimal equivalent

**Exit (Option 8):**
- Enter option 8 to exit the program

## Input Guidelines

- **Numbers:** Enter positive or negative integers
- **Binary:** Use only '0' and '1' characters
- **Menu Selection:** Enter numbers 1-8 only
- **Division:** Division by zero will display an error message

## Technical Details

- **Architecture:** x86_64 (64-bit)
- **System Calls:** Uses Linux system calls for I/O
- **Number Format:** Signed 64-bit integers
- **Binary Display:** Shows full 64-bit representation
- **Error Handling:** Includes division by zero and invalid input protection

## File Structure

```
calculator.asm    # Main assembly source code
build.sh          # Build script for easy compilation
README.md         # This documentation file
calculator        # Executable (created after building)
```

## Code Structure

The assembly code is organized into several sections:

- **`.data`:** Contains all string messages and constants
- **`.bss`:** Defines uninitialized data buffers
- **`.text`:** Contains the main program logic and functions

### Key Functions

- `_start`: Main program entry point
- `get_two_numbers`: Gets two numbers from user input
- `string_to_int`: Converts string input to integer
- `int_to_string`: Converts integer to string for display
- `int_to_binary`: Converts integer to binary string
- `binary_to_int`: Converts binary string to integer
- `print_result`: Displays calculation results

## Troubleshooting

**Build Errors:**
- Ensure NASM is installed: `nasm --version`
- Check that you're on a 64-bit Linux system: `uname -m`
- Verify file permissions: `ls -la calculator.asm`

**Runtime Errors:**
- Make sure the executable has run permissions: `chmod +x calculator`
- Try running with `./calculator` (not just `calculator`)

**Input Issues:**
- Use only digits and optional minus sign for numbers
- Use only '0' and '1' for binary input
- Press Enter after each input

## License

This project is provided as-is for educational and demonstration purposes.

## Contributing

Feel free to submit issues, suggestions, or improvements to enhance the calculator's functionality.