#include <stdio.h>

// Function to calculate factorial
unsigned long long factorial(int n) {
    if (n < 0) return 0;  // Factorial not defined for negative numbers
    if (n == 0 || n == 1) return 1;
    
    unsigned long long result = 1;
    for (int i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}

int main() {
    int number;
    
    printf("=== Factorial Calculator ===\n");
    printf("Enter a number: ");
    scanf("%d", &number);
    
    if (number < 0) {
        printf("Error: Factorial is not defined for negative numbers.\n");
    } else {
        unsigned long long result = factorial(number);
        printf("Factorial of %d = %llu\n", number, result);
    }
    
    return 0;
}

/*
Compilation and Execution:
gcc factorial.c -o factorial
./factorial

Sample Output:
=== Factorial Calculator ===
Enter a number: 5
Factorial of 5 = 120
*/