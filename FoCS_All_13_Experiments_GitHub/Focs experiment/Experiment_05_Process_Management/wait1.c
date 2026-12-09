#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    int status;
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  : working for 2 seconds...\n");
        sleep(2);
        exit(5);
    }
    pid_t done = wait(&status);
    if (WIFEXITED(status))
        printf("Parent : child %d finished with exit status %d\n", done, WEXITSTATUS(status));
    return 0;
}
