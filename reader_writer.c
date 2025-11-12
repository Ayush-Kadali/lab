#include <stdio.h>
#include <pthread.h>
#include <semaphore.h>
#include <unistd.h>

sem_t mutex, wrt;
int readcount = 0;
int data = 0;

void* reader(void* arg) {
    int reader_id = *(int*)arg;
    
    sem_wait(&mutex);
    readcount++;
    if(readcount == 1) {
        sem_wait(&wrt);
    }
    sem_post(&mutex);
    
    printf("Reader %d is reading data: %d\n", reader_id, data);
    sleep(1);
    
    sem_wait(&mutex);
    readcount--;
    if(readcount == 0) {
        sem_post(&wrt);
    }
    sem_post(&mutex);
    
    return NULL;
}

void* writer(void* arg) {
    int writer_id = *(int*)arg;
    
    sem_wait(&wrt);
    
    data = writer_id * 10;
    printf("Writer %d wrote data: %d\n", writer_id, data);
    sleep(2);
    
    sem_post(&wrt);
    
    return NULL;
}

int main() {
    pthread_t readers[3], writers[2];
    int reader_ids[] = {1, 2, 3};
    int writer_ids[] = {1, 2};
    
    sem_init(&mutex, 0, 1);
    sem_init(&wrt, 0, 1);
    
    for(int i = 0; i < 2; i++) {
        pthread_create(&writers[i], NULL, writer, &writer_ids[i]);
    }
    
    for(int i = 0; i < 3; i++) {
        pthread_create(&readers[i], NULL, reader, &reader_ids[i]);
    }
    
    for(int i = 0; i < 2; i++) {
        pthread_join(writers[i], NULL);
    }
    
    for(int i = 0; i < 3; i++) {
        pthread_join(readers[i], NULL);
    }
    
    sem_destroy(&mutex);
    sem_destroy(&wrt);
    
    return 0;
}
