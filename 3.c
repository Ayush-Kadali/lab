#include <stdio.h>
#include <stdlib.h>

typedef struct {
    int pid;
    int arrival;
    int burst;
    int start;
    int completion;
    int turnaround;
    int waiting;
} Process;

void sortByArrival(Process p[], int n) {
    for(int i = 0; i < n - 1; i++) {
        for(int j = 0; j < n - 1 - i; j++) {
            if(p[j].arrival > p[j+1].arrival) {
                Process tmp = p[j];
                p[j] = p[j+1];
                p[j+1] = tmp;
            }
        }
    }
}

void fcfsScheduling(Process p[], int n) {
    sortByArrival(p, n);
    
    int currentTime = 0;
    
    for(int i = 0; i < n; i++) {
        if(currentTime < p[i].arrival) {
            currentTime = p[i].arrival;
        }
        
        p[i].start = currentTime;
        p[i].completion = p[i].start + p[i].burst;
        p[i].turnaround = p[i].completion - p[i].arrival;
        p[i].waiting = p[i].turnaround - p[i].burst;
        
        currentTime = p[i].completion;
    }
}

void displayGanttChart(Process p[], int n) {
    printf("\nGantt Chart:\n");
    
    printf("|-");
    for(int i = 0; i < n; i++) {
        for(int j = 0; j < p[i].burst; j++) {
            printf("--");
        }
        printf("-|");
    }
    printf("\n");

    printf("| ");
    for(int i = 0; i < n; i++) {
        int spaces = p[i].burst - 1;
        for(int j = 0; j < spaces/2; j++) printf(" ");
        printf("P%d", p[i].pid);
        for(int j = 0; j < (spaces+1)/2; j++) printf(" ");
        printf(" | ");
    }
    printf("\n");

    printf("|-");
    for(int i = 0; i < n; i++) {
        for(int j = 0; j < p[i].burst; j++) {
            printf("--");
        }
        printf("-|");
    }
    printf("\n");

    printf("0");
    for(int i = 0; i < n; i++) {
        int spaces = p[i].burst * 2;
        for(int j = 0; j < spaces; j++) printf(" ");
        printf("%d", p[i].completion);
    }
    printf("\n");
}


void displayAverages(Process p[], int n) {
    float totalWaiting = 0, totalTurnaround = 0;
    
    for(int i = 0; i < n; i++) {
        totalWaiting += p[i].waiting;
        totalTurnaround += p[i].turnaround;
    }
    
    printf("\nAverage Waiting Time = %.2f / %d =  %.2f\n", totalWaiting, n, totalWaiting / n);
    printf("Average Turnaround Time = %.2f / %d =  %.2f\n", totalTurnaround, n, totalTurnaround / n);
}

int main() {
    int n;
    printf("Enter number of processes: ");
    scanf("%d", &n);

    Process *p = malloc(n * sizeof(Process));
    if (!p) {
        perror("malloc failed");
        exit(1);
    }


    for(int i = 0; i < n; i++) {
        p[i].pid = i + 1;
        printf("Process %d arrival time: ", p[i].pid);
        scanf("%d", &p[i].arrival);
        printf("Process %d burst time:   ", p[i].pid);
        scanf("%d", &p[i].burst);
    }

    fcfsScheduling(p, n);

    printf("\n--- FCFS Scheduling Results ---\n");
    printf("PID | Arrival | Burst | Start | Complete | Turnaround | Waiting\n");
    printf("----|---------|-------|-------|----------|------------|--------\n");
    for(int i = 0; i < n; i++) {
        printf(" %2d |    %2d   |  %2d   |  %2d   |    %2d    |     %2d     |   %2d\n",
               p[i].pid, p[i].arrival, p[i].burst,
               p[i].start, p[i].completion,
               p[i].turnaround, p[i].waiting);
    }

    displayGanttChart(p, n);
    
    displayAverages(p, n);

    free(p);
    return 0;
}
