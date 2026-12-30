#ifndef SIGN_H
#define SIGN_H

#include "process.h"

class S_MP;

#pragma interface

class SignRenderer : public Process {
  public:
    SignRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    ~SignRenderer() {
    }
    virtual void update();
};

// Ok this is trippy so I should explain it here:
// This struct is basically a conversion from the roomId you're in, to the roomId that has the map
// graphics. So a map is basically just a normal room that only has graphics, the map that you can view.
struct SignMapEntry {
    u16 roomId;
    u16 mapRoomId;
    u16 mapPositionX;
    u16 mapPositionY;
};

class Sign : public Process {
  public:
    s16 scrollX;
    s16 scrollY;
    u16 width;
    u16 height;
    u16 mapRoomId;
    u16 mapPositionX;
    u16 mapPositionY;
    u16 roomId;
    struct Sprite* arrows[4];
    struct Sprite* youAreHere;
    SignRenderer* renderer;
    S_MP* map;
    Process* panm;

    Sign(u8 priority, char* label, u16 roomId);
    ~Sign();
    virtual void update();
    void sub_8051A00();
    void sub_8051ACC();
};

#endif
