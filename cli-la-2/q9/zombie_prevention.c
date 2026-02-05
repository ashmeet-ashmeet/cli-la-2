#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {

    // Create multiple child processes
    for(int i=0;i<3;i++){
        pid_t pid=fork();

        // Child exits immediately
        if(pid==0){
            printf("Child %d exiting\n", getpid());
            exit(0);
        }
    }

    // Parent waits and cleans up children to prevent zombies
    pid_t pid;
    while((pid=wait(NULL))>0){
        printf("Cleaned child PID %d\n", pid);
    }

    return 0;
}
