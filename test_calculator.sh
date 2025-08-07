#!/bin/bash

echo "Testing Assembly Calculator..."

# Test 1: Exit immediately
echo "Test 1: Exit test"
echo "8" | timeout 3 ./calculator
if [ $? -eq 0 ]; then
    echo "✓ Exit test passed"
else
    echo "✗ Exit test failed"
fi

echo ""

# Test 2: Simple addition
echo "Test 2: Addition test"
echo -e "1\n5\n3\n8" | timeout 5 ./calculator
if [ $? -eq 0 ]; then
    echo "✓ Addition test completed"
else
    echo "✗ Addition test failed or timed out"
fi

echo ""

# Test 3: Division by zero
echo "Test 3: Division by zero test"
echo -e "4\n10\n0\n8" | timeout 5 ./calculator
if [ $? -eq 0 ]; then
    echo "✓ Division by zero test completed"
else
    echo "✗ Division by zero test failed or timed out"
fi

echo "All tests completed!"