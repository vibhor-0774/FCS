#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  : PID %d exiting immediately\n", getpid());
        exit(0);
    }
    printf("Parent : PID %d sleeping, never calls wait()\n", getpid());
    sleep(8);
    return 0;
}
