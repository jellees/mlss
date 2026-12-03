#include "global.h"
#include "heap.h"
#include "idle_task.h"

u8 gIdleTaskSuspended;

/**
 * Registers of the suspended idle task: r0-r12, CPSR, 2 unused words.
 */
u32 gIdleTaskRegisters[16];

void* gIdleTaskStackPointer;

/**
 * Stack pointer of the main program while the idle task runs.
 */
void* gMainStackPointer;

/**
 * Address where the suspended idle task continues.
 */
void* gIdleTaskResumeAddress;

/**
 * The current idle task, NULL for none.
 */
IdleTask gIdleTask;

u8 gIdleTaskRunning;

void initIdleTask() {
    gIdleTaskSuspended = false;
    gIdleTaskStackPointer = gIwramHeapEnd;
    gIdleTask = NULL;
}
