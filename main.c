// main.c
// C program that calls the assembly factorial function

#include <stdio.h>

// Declare the external assembly function
extern unsigned long long factorial_asm(int n);

int main() {
    int number;
    
    printf("=== Factorial Calculator (Assembly + C) ===\n");
    printf("This program calls an assembly function to calculate factorial.\n\n");
    
    printf("Enter a number: ");
    scanf("%d", &number);
    
    if (number < 0) {
        printf("Error: Factorial is not defined for negative numbers.\n");
        return 1;
    } 
    
    if (number > 20) {
        printf("Warning: Result may overflow for numbers > 20\n");
    }
    
    // Call the assembly function
    unsigned long long result = factorial_asm(number);
    
    printf("\nFactorial of %d = %llu\n", number, result);
    
    // Show calculation steps for clarity
    printf("\nCalculation: %d! = ", number);
    if (number == 0 || number == 1) {
        printf("1\n");
    } else {
        for (int i = number; i > 1; i--) {
            printf("%d", i);
            if (i > 2) printf(" × ");
        }
        printf(" = %llu\n", result);
    }
    
    return 0;
}

 