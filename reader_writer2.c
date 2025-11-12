#include <stdio.h>
#include <pthread.h>
#include <semaphore.h>
#include <fcntl.h>
#include <unistd.h>

sem_t *mutex;
sem_t *writeblock;
int data = 0;
int rcount = 0;

void* reader(void* arg) {
    int id = *(int*)arg;
    sem_wait(mutex);
    rcount++;
    if (rcount == 1)
        sem_wait(writeblock);
    sem_post(mutex);
    printf("Reader %d reads data: %d\n", id, data);
    sleep(1);
    sem_wait(mutex);
    rcount--;
    if (rcount == 0)
        sem_post(writeblock);
    sem_post(mutex);
    return NULL;
}

void* writer(void* arg) {
    int id = *(int*)arg;
    sem_wait(writeblock);
    data = id * 10;
    printf("Writer %d writes data: %d\n", id, data);
    sleep(2);
    sem_post(writeblock);
    return NULL;
}

int main() {
    pthread_t readers[3], writers[2];
    int reader_ids[3] = {1, 2, 3};
    int writer_ids[2] = {1, 2};
    mutex = sem_open("/mutex_sem", O_CREAT, 0644, 1);
    writeblock = sem_open("/writeblock_sem", O_CREAT, 0644, 1);
    for (int i = 0; i < 2; i++)
        pthread_create(&writers[i], NULL, writer, &writer_ids[i]);
    for (int i = 0; i < 3; i++)
        pthread_create(&readers[i], NULL, reader, &reader_ids[i]);
    for (int i = 0; i < 2; i++)
        pthread_join(writers[i], NULL);
    for (int i = 0; i < 3; i++)
        pthread_join(readers[i], NULL);
    sem_close(mutex);
    sem_close(writeblock);
    sem_unlink("/mutex_sem");
    sem_unlink("/writeblock_sem");
    return 0;
}
