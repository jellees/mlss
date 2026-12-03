#ifndef DECOMPRESS_H
#define DECOMPRESS_H

#define DECOMPRESS_QUEUE_SIZE 32

typedef void (*DecompressRoutine)(void* src, void* dest);

enum DecompressJobStatus { DECOMPRESS_JOB_DONE, DECOMPRESS_JOB_NEW, DECOMPRESS_JOB_QUEUED };

struct DecompressJob {
    DecompressJobStatus status;

    void* src;
    u8* dest;

    /**
     * Called when the job is done.
     */
    void (*onFinished)();
};

extern u8 gDecompressJobCount;
extern DecompressRoutine gDecompress;

bool queueDecompressJob(DecompressJob* job);

u32 getDecompressedSize(void* src);

void initDecompressJobs();

extern "C" {
/**
 * The decompression routine in the ROM.
 */
void decompress(void* src, void* dest);

extern u8 decompressEnd[];

/**
 * The background task that runs the jobs in the queue.
 */
void runDecompressJobs();
}

#endif
