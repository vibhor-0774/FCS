#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child (PID %d) is replacing itself with ls -l\n", getpid());
        execlp("ls", "ls", "-l", NULL);
        perror("exec failed");
    } else {
        wait(NULL);
        printf("Parent (PID %d): child has finished\n", getpid());
    }
    return 0;
}
