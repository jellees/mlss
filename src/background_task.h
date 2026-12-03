#ifndef BACKGROUND_TASK_H
#define BACKGROUND_TASK_H

typedef void (*BackgroundTask)();

extern u8 gBackgroundTaskSuspended;
extern u32 gBackgroundTaskRegisters[16];
extern void* gBackgroundTaskStackPointer;
extern void* gMainStackPointer;
extern void* gBackgroundTaskResumeAddress;
extern BackgroundTask gBackgroundTask;
extern u8 gBackgroundTaskRunning;

void initBackgroundTask();

extern "C" {
/**
 * Starts or resumes the background task. Returns when it is done or when VBlank starts. This is ARM
 * code: Thumb code calls it through runBackgroundTaskFromThumb.
 */
void runBackgroundTask();

void runBackgroundTaskFromThumb();
}

#endif
