#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>

// Handler for SIGTERM
void sigterm_handler(int sig){
    printf("SIGTERM received — continuing execution.\n");
}

// Handler for SIGINT
void sigint_handler(int sig){
    printf("SIGINT received — exiting gracefully.\n");
    exit(0);
}

int main(){

    // Register signal handlers
    signal(SIGTERM, sigterm_handler);
    signal(SIGINT, sigint_handler);

    // Child sends SIGTERM after 5 seconds
    if(fork()==0){
        sleep(5);
        kill(getppid(), SIGTERM);
        exit(0);
    }

    // Another child sends SIGINT after 10 seconds
    if(fork()==0){
        sleep(10);
        kill(getppid(), SIGINT);
        exit(0);
    }

    // Parent waits indefinitely for signals
    while(1){
        pause();
    }
}
