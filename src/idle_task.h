#ifndef IDLE_TASK_H
#define IDLE_TASK_H

typedef void (*IdleTask)();

extern u8 gIdleTaskSuspended;
extern u32 gIdleTaskRegisters[16];
extern void* gIdleTaskStackPointer;
extern void* gMainStackPointer;
extern void* gIdleTaskResumeAddress;
extern IdleTask gIdleTask;
extern u8 gIdleTaskRunning;

void initIdleTask();

extern "C" {
/**
 * Starts or resumes the idle task. Returns when it is done or when VBlank starts. This is ARM code:
 * Thumb code calls it through runIdleTaskFromThumb.
 */
void runIdleTask();

void runIdleTaskFromThumb();
}

#endif
