#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    void *start = sbrk(0);
    printf("Initial program break        : %p\n", start);

    int *a = (int *)malloc(10 * sizeof(int));
    printf("malloc(40 bytes) returned    : %p\n", (void *)a);
    printf("Program break after malloc   : %p\n", sbrk(0));

    void *old = sbrk(4096);
    printf("sbrk(4096) returned old break: %p\n", old);
    printf("New program break            : %p\n", sbrk(0));

    for (int i = 0; i < 10; i++)
        a[i] = i * i;
    printf("a[9] = %d\n", a[9]);

    free(a);
    return 0;
}
