#include <stdio.h>
#include <string.h>
#include <stdlib.h>

// PROBLEM 1: Unsafe scanf usage
void unsafe_input_example() {
    char buffer[50];
    printf("Enter name (UNSAFE): ");
    // PROBLEM: No bounds checking, no null termination guarantee
    scanf("%s", buffer);
    printf("You entered: %s\n", buffer);
}

// SOLUTION 1: Safe input with fgets
void safe_input_example() {
    char buffer[50];
    printf("Enter name (SAFE): ");
    
    if (fgets(buffer, sizeof(buffer), stdin) != NULL) {
        // Remove newline character if present
        size_t len = strlen(buffer);
        if (len > 0 && buffer[len-1] == '\n') {
            buffer[len-1] = '\0';
        }
        // fgets automatically null-terminates
        printf("You entered: %s\n", buffer);
    }
}

// PROBLEM 2: Manual string building without null termination
void unsafe_string_building() {
    char buffer[50];
    int i = 0;
    char c;
    
    printf("Enter characters (press Enter to finish): ");
    while ((c = getchar()) != '\n' && i < 49) {
        buffer[i++] = c;
    }
    // PROBLEM: Missing null terminator
    printf("You built: %s\n", buffer); // Undefined behavior!
}

// SOLUTION 2: Proper string building with null termination
void safe_string_building() {
    char buffer[50];
    int i = 0;
    char c;
    
    printf("Enter characters (press Enter to finish): ");
    while ((c = getchar()) != '\n' && i < 49) {
        buffer[i++] = c;
    }
    buffer[i] = '\0'; // CRITICAL: Always null-terminate
    printf("You built: %s\n", buffer);
}

// PROBLEM 3: Using strncpy without ensuring null termination
void unsafe_strncpy_example() {
    char source[] = "This is a very long string that might not fit";
    char dest[20];
    
    // PROBLEM: strncpy doesn't guarantee null termination
    strncpy(dest, source, sizeof(dest));
    printf("Copied: %s\n", dest); // Potential undefined behavior
}

// SOLUTION 3: Safe string copying with guaranteed null termination
void safe_strncpy_example() {
    char source[] = "This is a very long string that might not fit";
    char dest[20];
    
    strncpy(dest, source, sizeof(dest) - 1);
    dest[sizeof(dest) - 1] = '\0'; // Ensure null termination
    printf("Copied: %s\n", dest);
}

// SOLUTION 4: Using safer alternatives
void modern_safe_input() {
    char buffer[50];
    
    printf("Enter name (using scanf with width specifier): ");
    // Use width specifier to prevent overflow
    if (scanf("%49s", buffer) == 1) {
        printf("You entered: %s\n", buffer);
    }
    
    // Clear input buffer
    int c;
    while ((c = getchar()) != '\n' && c != EOF);
}

// SOLUTION 5: Dynamic memory allocation with proper handling
void dynamic_input_example() {
    char *buffer = malloc(100);
    if (buffer == NULL) {
        printf("Memory allocation failed\n");
        return;
    }
    
    printf("Enter text: ");
    if (fgets(buffer, 100, stdin) != NULL) {
        // Remove newline if present
        size_t len = strlen(buffer);
        if (len > 0 && buffer[len-1] == '\n') {
            buffer[len-1] = '\0';
        }
        printf("You entered: %s\n", buffer);
    }
    
    free(buffer); // Don't forget to free!
}

int main() {
    printf("=== Input Safety Examples ===\n\n");
    
    printf("1. Safe input with fgets:\n");
    safe_input_example();
    
    printf("\n2. Safe string building:\n");
    safe_string_building();
    
    printf("\n3. Safe string copying:\n");
    safe_strncpy_example();
    
    printf("\n4. Safe scanf with width specifier:\n");
    modern_safe_input();
    
    printf("\n5. Dynamic memory example:\n");
    dynamic_input_example();
    
    return 0;
}