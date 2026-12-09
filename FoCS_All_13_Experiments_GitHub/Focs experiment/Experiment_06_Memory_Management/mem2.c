#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main()
{
    size_t size = 200 * 1024 * 1024; /* 200 MB */
    char *p = malloc(size);
    memset(p, 1, size);              /* touch every page so it becomes resident */
    printf("Allocated and used 200 MB, PID = %d\n", getpid());
    sleep(5);
    free(p);
    return 0;
}
