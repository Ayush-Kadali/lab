#include <stdio.h>
#include <stdlib.h>
#include <string.h>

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
    
    typedef struct {
        int pid;        // -1 for idle
        int duration;
        int endTime;
    } Segment;
    
    Segment segments[2*n];
    int segmentCount = 0;
    int currentTime = 0;
    
    for(int i = 0; i < n; i++) {
        if(currentTime < p[i].start) {
            segments[segmentCount].pid = -1;
            segments[segmentCount].duration = p[i].start - currentTime;
            segments[segmentCount].endTime = p[i].start;
            segmentCount++;
            currentTime = p[i].start;
        }

        segments[segmentCount].pid = p[i].pid;
        segments[segmentCount].duration = p[i].burst;
        segments[segmentCount].endTime = p[i].completion;
        segmentCount++;
        currentTime = p[i].completion;
    }

    int multiplier = 4; 

    for(int i = 0; i < segmentCount; i++) {
        printf("+");
        for(int j = 0; j < segments[i].duration * multiplier; j++) {
            printf("-");
        }
    }
    printf("+\n");

    for(int i = 0; i < segmentCount; i++) {
        printf("|");
        int width = segments[i].duration * multiplier;

        char content[20];
        if(segments[i].pid == -1) {
            strcpy(content, "IDLE");
        } else {
            sprintf(content, "P%d", segments[i].pid);
        }

        int contentLen = strlen(content);
        int leftSpaces = (width - contentLen) / 2;
        int rightSpaces = width - contentLen - leftSpaces;

        for(int j = 0; j < leftSpaces; j++) printf(" ");
        printf("%s", content);
        for(int j = 0; j < rightSpaces; j++) printf(" ");
    }
    printf("|\n");


    for(int i = 0; i < segmentCount; i++) {
        printf("+");
        for(int j = 0; j < segments[i].duration * multiplier; j++) {
            printf("-");
        }
    }
    printf("+\n");

    printf("0");
    for(int i = 0; i < segmentCount; i++) {
        int spaces = segments[i].duration * multiplier;
        for(int j = 0; j < spaces; j++) printf(" ");
        printf("%d", segments[i].endTime);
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
