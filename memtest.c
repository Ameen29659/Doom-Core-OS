#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define SIZE (72 * 1024 * 1024)

int main(void)
{
    char *memory;

    printf("=== DOOM-CORE OS ===\n");
    printf("Group 1 - Memory Testing Program\n");

    printf("Allocating 72 MB of memory...\n");

    memory = malloc(SIZE);

    if (memory == NULL) {
        printf("Memory allocation failed!\n");
        return 1;
    }

    memset(memory, 1, SIZE);

    printf("72 MB allocated successfully.\n");
    printf("Holding memory for 30 seconds...\n");

    sleep(30);

    free(memory);

    printf("Memory released successfully.\n");

    return 0;
}
