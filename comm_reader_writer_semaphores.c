#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include <semaphore.h>
#include <unistd.h>

sem_t mutex, wrt;       
int sharedvar = 99;     
int readcount = 0;      


void* reader(void* arg) {
    int id = *((int*)arg);
    free(arg);  

    
    sem_wait(&mutex);
    readcount++;
    if (readcount == 1)        
        sem_wait(&wrt);
    sem_post(&mutex);

    
    printf("Reader %d is reading sharedvar = %d\n", id, sharedvar);
    sleep(1); 
    printf("Reader %d finished reading\n", id);

    
    sem_wait(&mutex);
    readcount--;
    if (readcount == 0)        
        sem_post(&wrt);
    sem_post(&mutex);

    pthread_exit(NULL);
}


void* writer(void* arg) {
    int id = *((int*)arg);
    free(arg);

    
    printf("Writer %d is trying to enter CS\n", id);
    sem_wait(&wrt);

    
    printf("Writer %d has entered CS\n", id);
    sharedvar++;
    printf("Writer %d changed sharedvar to %d\n", id, sharedvar);
    sleep(2); 
    printf("Writer %d is leaving CS\n", id);

    sem_post(&wrt);

    pthread_exit(NULL);
}

int main() {
    int n_readers, n_writers;
    printf("Enter number of readers and writers: ");
    scanf("%d %d", &n_readers, &n_writers);

    pthread_t rtid[n_readers], wtid[n_writers];

    
    sem_init(&mutex, 0, 1);
    sem_init(&wrt, 0, 1);

    
    for (int i = 0; i < n_writers; i++) {
        int *id = malloc(sizeof(int));
        *id = i + 1;
        pthread_create(&wtid[i], NULL, writer, id);
    }

    
    for (int i = 0; i < n_readers; i++) {
        int *id = malloc(sizeof(int));
        *id = i + 1;
        pthread_create(&rtid[i], NULL, reader, id);
    }

    
    for (int i = 0; i < n_writers; i++)
        pthread_join(wtid[i], NULL);

    
    for (int i = 0; i < n_readers; i++)
        pthread_join(rtid[i], NULL);

    
    sem_destroy(&mutex);
    sem_destroy(&wrt);

    return 0;
}
