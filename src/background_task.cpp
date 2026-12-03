#include "global.h"
#include "heap.h"
#include "background_task.h"

u8 gBackgroundTaskSuspended;

/**
 * Registers of the suspended background task: r0-r12, CPSR, 2 unused words.
 */
u32 gBackgroundTaskRegisters[16];

void* gBackgroundTaskStackPointer;

/**
 * Stack pointer of the main program while the background task runs.
 */
void* gMainStackPointer;

/**
 * Address where the suspended background task continues.
 */
void* gBackgroundTaskResumeAddress;

/**
 * The current background task, NULL for none.
 */
BackgroundTask gBackgroundTask;

u8 gBackgroundTaskRunning;

void initBackgroundTask() {
    gBackgroundTaskSuspended = false;
    gBackgroundTaskStackPointer = gIwramHeapEnd;
    gBackgroundTask = NULL;
}
