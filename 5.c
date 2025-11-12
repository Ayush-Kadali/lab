#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <limits.h>

typedef struct {
    int pid;
    int arrival;
    int burst;
    int start;
    int completion;
    int turnaround;
    int waiting;
    int remaining;
} Process;

typedef struct {
    int pid;        // -1 for IDLE
    int start;
    int end;
} Segment;

static void printResults(Process *p, int n, const char *title) {
    Process *copy = malloc(n * sizeof(Process));
    for (int i=0;i<n;i++) copy[i] = p[i];
    for (int i=0;i<n-1;i++) {
        for (int j=0;j<n-1-i;j++) {
            if (copy[j].pid > copy[j+1].pid) {
                Process tmp = copy[j]; copy[j]=copy[j+1]; copy[j+1]=tmp;
            }
        }
    }

    printf("\n--- %s ---\n", title);
    printf("PID | Arr | Bur | Sta | Comp | Turn | Wait\n");
    printf("----|-----|-----|-----|------|------|-----\n");
    double sumT=0, sumW=0;
    for (int i=0;i<n;i++) {
        printf(" %2d | %3d | %3d | %3d | %4d | %4d | %4d\n",
               copy[i].pid, copy[i].arrival, copy[i].burst,
               copy[i].start, copy[i].completion,
               copy[i].turnaround, copy[i].waiting);
        sumT += copy[i].turnaround;
        sumW += copy[i].waiting;
    }
    printf("\nAverage Waiting Time = %.2f\n", sumW/n);
    printf("Average Turnaround Time = %.2f\n", sumT/n);
    free(copy);
}

static void displayGantt(Segment *seg, int segCount) {
    if (segCount <= 0) return;
    int multiplier = 4; // adjust for spacing

    printf("\nGantt Chart:\n");

    // Top border
    for (int i=0;i<segCount;i++) {
        printf("+");
        int width = (seg[i].end - seg[i].start) * multiplier;
        for (int k=0;k<width;k++) printf("-");
    }
    printf("+\n");

    for (int i=0;i<segCount;i++) {
        printf("|");
        int width = (seg[i].end - seg[i].start) * multiplier;
        const char *label = (seg[i].pid == -1) ? "IDLE" : NULL;
        char buf[16];
        if (!label) { snprintf(buf, sizeof(buf), "P%d", seg[i].pid); label = buf; }
        int len = (int)strlen(label);
        if (len > width) len = width; // extreme case safeguard
        int left = (width - len)/2;
        int right = width - len - left;
        for (int k=0;k<left;k++) printf(" ");
        fwrite(label, 1, len, stdout);
        for (int k=0;k<right;k++) printf(" ");
    }
    printf("|\n");

    for (int i=0;i<segCount;i++) {
        printf("+");
        int width = (seg[i].end - seg[i].start) * multiplier;
        for (int k=0;k<width;k++) printf("-");
    }
    printf("+\n");

    printf("%d", seg[0].start);
    for (int i=0;i<segCount;i++) {
        int width = (seg[i].end - seg[i].start) * multiplier;
        for (int k=0;k<width;k++) printf(" ");
        printf("%d", seg[i].end);
    }
    printf("\n");
}

static int cmpArrivalThenBurst(const void *a, const void *b) {
    const Process *x = (const Process *)a;
    const Process *y = (const Process *)b;
    if (x->arrival != y->arrival) return x->arrival - y->arrival;
    if (x->burst != y->burst) return x->burst - y->burst;
    return x->pid - y->pid;
}

void runSJF(Process *procs, int n) {
    Process *p = malloc(n * sizeof(Process));
    for (int i=0;i<n;i++) p[i] = procs[i];
    qsort(p, n, sizeof(Process), cmpArrivalThenBurst);

    Segment *timeline = malloc((2*n) * sizeof(Segment));
    int segCount = 0;

    int completed = 0;
    int time = 0;
    int *done = calloc(n, sizeof(int)); // 0 not done, 1 done

    while (completed < n) {
        int idx = -1;
        int bestBurst = INT_MAX;
        for (int i=0;i<n;i++) {
            if (!done[i] && p[i].arrival <= time) {
                if (p[i].burst < bestBurst) {
                    bestBurst = p[i].burst;
                    idx = i;
                }
            }
        }

        if (idx == -1) {
            int nextArrival = INT_MAX;
            for (int i=0;i<n;i++) {
                if (!done[i] && p[i].arrival < nextArrival) {
                    nextArrival = p[i].arrival;
                }
            }
            if (nextArrival > time) {
                timeline[segCount++] = (Segment){ .pid = -1, .start = time, .end = nextArrival };
                time = nextArrival;
            }
            continue;
        }

        p[idx].start = time;
        p[idx].completion = time + p[idx].burst;
        p[idx].turnaround = p[idx].completion - p[idx].arrival;
        p[idx].waiting = p[idx].start - p[idx].arrival;

        timeline[segCount++] = (Segment){ .pid = p[idx].pid, .start = p[idx].start, .end = p[idx].completion };

        time = p[idx].completion;
        done[idx] = 1;
        completed++;
    }

    for (int i=0;i<n;i++) {
        int pid = p[i].pid;
        for (int j=0;j<n;j++) {
            if (procs[j].pid == pid) {
                procs[j].start = p[i].start;
                procs[j].completion = p[i].completion;
                procs[j].turnaround = p[i].turnaround;
                procs[j].waiting = p[i].waiting;
                break;
            }
        }
    }

    printResults(procs, n, "Non-preemptive SJF (SJN)");
    displayGantt(timeline, segCount);

    free(timeline);
    free(done);
    free(p);
}

void runSRTF(Process *procs, int n) {
    Process *p = malloc(n * sizeof(Process));
    for (int i=0;i<n;i++) {
        p[i] = procs[i];
        p[i].remaining = p[i].burst;
        p[i].start = -1; // not yet started
    }

    Segment *timeline = malloc((4*n + 16) * sizeof(Segment));
    int segCount = 0;

    int completed = 0;
    int time = 0;
    int lastPid = -2; // last running pid in timeline to merge contiguous segments

    int anyArrival = INT_MAX;
    for (int i=0;i<n;i++) if (p[i].arrival < anyArrival) anyArrival = p[i].arrival;
    if (anyArrival > 0) {
        timeline[segCount++] = (Segment){ .pid = -1, .start = 0, .end = anyArrival };
        time = anyArrival;
        lastPid = -1;
    }

    while (completed < n) {
        int idx = -1;
        int minRemain = INT_MAX;

        for (int i=0;i<n;i++) {
            if (p[i].arrival <= time && p[i].remaining > 0) {
                if (p[i].remaining < minRemain) {
                    minRemain = p[i].remaining;
                    idx = i;
                }
            }
        }

        if (idx == -1) {
            int nextArrival = INT_MAX;
            for (int i=0;i<n;i++) {
                if (p[i].remaining > 0 && p[i].arrival > time && p[i].arrival < nextArrival) {
                    nextArrival = p[i].arrival;
                }
            }
            if (nextArrival == INT_MAX) break;
            if (lastPid == -1) {
                timeline[segCount-1].end = nextArrival;
            } else {
                timeline[segCount++] = (Segment){ .pid = -1, .start = time, .end = nextArrival };
            }
            time = nextArrival;
            lastPid = -1;
            continue;
        }

        if (p[idx].start == -1) p[idx].start = time;

        int runningPid = p[idx].pid;
        if (lastPid == runningPid && segCount > 0) {
            timeline[segCount-1].end += 1;
        } else {
            timeline[segCount++] = (Segment){ .pid = runningPid, .start = time, .end = time+1 };
            lastPid = runningPid;
        }

        p[idx].remaining--;
        time++;

        if (p[idx].remaining == 0) {
            p[idx].completion = time;
            p[idx].turnaround = p[idx].completion - p[idx].arrival;
            p[idx].waiting = p[idx].turnaround - p[idx].burst;
            completed++;
            lastPid = runningPid;
        }
    }

    for (int i=0;i<n;i++) {
        int pid = p[i].pid;
        for (int j=0;j<n;j++) {
            if (procs[j].pid == pid) {
                procs[j].start = p[i].start;
                procs[j].completion = p[i].completion;
                procs[j].turnaround = p[i].turnaround;
                procs[j].waiting = p[i].waiting;
                break;
            }
        }
    }

    printResults(procs, n, "Preemptive SJF (SRTF)");
    displayGantt(timeline, segCount);

    free(timeline);
    free(p);
}

int main(void) {
    int n;
    printf("Enter number of processes: ");
    if (scanf("%d", &n) != 1 || n <= 0) {
        fprintf(stderr, "Invalid n\n");
        return 1;
    }

    Process *procs = malloc(n * sizeof(Process));
    if (!procs) { perror("malloc"); return 1; }

    for (int i=0;i<n;i++) {
        procs[i].pid = i+1;
        printf("Process %d arrival time: ", procs[i].pid);
        scanf("%d", &procs[i].arrival);
        printf("Process %d burst time:   ", procs[i].pid);
        scanf("%d", &procs[i].burst);
    }

    printf("\nSelect scheduling:\n");
    printf("1) Non-preemptive SJF (SJN)\n");
    printf("2) Preemptive SJF (SRTF)\n");
    printf("3) Run both\n");
    printf("Choice: ");
    int ch; scanf("%d", &ch);

    if (ch == 1 || ch == 3) {
        Process *a = malloc(n * sizeof(Process));
        for (int i=0;i<n;i++) a[i] = procs[i];
        runSJF(a, n);
        free(a);
    }

    if (ch == 2 || ch == 3) {
        Process *b = malloc(n * sizeof(Process));
        for (int i=0;i<n;i++) b[i] = procs[i];
        runSRTF(b, n);
        free(b);
    }

    free(procs);
    return 0;
}
