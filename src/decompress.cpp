#include "global.h"
#include "heap.h"
#include "background_task.h"
#include "decompress.h"

/**
 * Number of unfinished jobs.
 */
u8 gDecompressJobCount;

/**
 * The copy of decompress in RAM, to decompress data immediately.
 */
DecompressRoutine gDecompress;

DecompressJob* gDecompressJobs[DECOMPRESS_QUEUE_SIZE];

/**
 * Index in gDecompressJobs of the job that runs first.
 */
u8 gDecompressJobIndex;

/**
 * Queues a job for decompression. Returns false if the job is already queued, if another job has the
 * same destination or if the queue is full.
 *
 * When decompression is not the current background task, it decompresses the data immediately and
 * returns false too.
 */
bool queueDecompressJob(DecompressJob* job) {
    if (gBackgroundTask == runDecompressJobs) {
        if (job->status == DECOMPRESS_JOB_DONE || job->status == DECOMPRESS_JOB_NEW) {
            int index = gDecompressJobIndex;
            int i = 0;

            while (true) {
                if (gDecompressJobs[index] != NULL && gDecompressJobs[index]->dest == job->dest) {
                    break;
                }

                if (gDecompressJobs[index] == NULL) {
                    gDecompressJobs[index] = job;
                    job->status = DECOMPRESS_JOB_QUEUED;
                    gDecompressJobCount++;
                    return true;
                }

                index++;
                index %= DECOMPRESS_QUEUE_SIZE;

                i++;
                if (i >= DECOMPRESS_QUEUE_SIZE) {
                    break;
                }
            }
        }
    } else {
        gDecompress(job->src, job->dest);
        job->status = DECOMPRESS_JOB_DONE;
    }

    return false;
}

u32 getDecompressedSize(void* src) {
    u8* data = (u8*)src;
    u32 size = *data;
    u32 value = size >> 6;

    size &= 0x3F;
    if (value != 0) {
        int shift = 6;
        int i;

        for (i = value; i != 0; i--) {
            data++;
            value = *data;
            size += value << shift;
            shift += 8;
        }
    }

    size++;

    return size;
}

void initDecompressJobs() {
    int size = decompressEnd - (u8*)decompress;
    u8* routine = new (0, "DECD", 0) u8[size];

    gDecompress = (DecompressRoutine)routine;
    CpuCopy32(decompress, routine, size);
    gBackgroundTask = runDecompressJobs;
    gDecompressJobIndex = 0;
    gDecompressJobCount = 0;
}
