#!/bin/bash

echo "Building Assembly Calculator..."

# Assemble the source code
nasm -f elf64 calculator.asm -o calculator.o

if [ $? -ne 0 ]; then
    echo "Error: Assembly failed"
    exit 1
fi

# Link the object file
ld calculator.o -o calculator

if [ $? -ne 0 ]; then
    echo "Error: Linking failed"
    exit 1
fi

# Clean up object file
rm calculator.o

echo "Build successful! Run with: ./calculator"