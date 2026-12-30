#ifndef VECTOR_3D_H
#define VECTOR_3D_H

#include "global.h"

// src/model_3d.cpp has the implementation pragma. It emits the inline functions of this file
// in reverse order of definition, so their order matters. Include common.h before this file.
#pragma interface

// dword_3001038 + 0x10C: the division routine in IWRAM
#define DIVIDE                                                             \
    ((int (*)(int, int))((u8*)dword_3001038                              \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

// 24.8 fixed-point vector.
class Vector3D {
  public:
    s32 x;
    s32 y;
    s32 z;
    s32 field_C;

    Vector3D();
    Vector3D(s32 x, s32 y, s32 z);
    Vector3D(const Vector3D& other);
    virtual ~Vector3D();

    Vector3D& operator=(const Vector3D& other);
    Vector3D operator+(const Vector3D& other) const;
    Vector3D& operator+=(const Vector3D& other);
    Vector3D operator-(const Vector3D& other) const;
    Vector3D& operator-=(const Vector3D& other);
    Vector3D operator-() const;
    Vector3D operator%(const Vector3D& other) const;
    Vector3D& operator%=(const Vector3D& other);
    Vector3D operator*(s32 factor) const;
    Vector3D& operator*=(s32 factor);
    void reset();
};

// The constructors call reset and operator= instead of inlining them because those are defined later.
inline Vector3D::Vector3D() {
    reset();
}

inline Vector3D::Vector3D(s32 x, s32 y, s32 z) {
    this->x = x;
    this->y = y;
    this->z = z;
}

inline Vector3D::Vector3D(const Vector3D& other) {
    *this = other;
}

inline Vector3D::~Vector3D() {
}

inline Vector3D& Vector3D::operator=(const Vector3D& other) {
    x = other.x;
    y = other.y;
    z = other.z;
    return *this;
}

inline Vector3D Vector3D::operator+(const Vector3D& other) const {
    return Vector3D(x + other.x, y + other.y, z + other.z);
}

inline Vector3D& Vector3D::operator+=(const Vector3D& other) {
    x += other.x;
    y += other.y;
    z += other.z;
    return *this;
}

inline Vector3D Vector3D::operator-(const Vector3D& other) const {
    return Vector3D(x - other.x, y - other.y, z - other.z);
}

inline Vector3D& Vector3D::operator-=(const Vector3D& other) {
    x -= other.x;
    y -= other.y;
    z -= other.z;
    return *this;
}

inline Vector3D Vector3D::operator-() const {
    return Vector3D(-x, -y, -z);
}

// Cross product.
inline Vector3D Vector3D::operator%(const Vector3D& other) const {
    return Vector3D(y * other.z - z * other.y, z * other.x - x * other.z,
                    x * other.y - y * other.x);
}

inline Vector3D& Vector3D::operator%=(const Vector3D& other) {
    *this = *this % other;
    return *this;
}

// Multiplies by an integer; operator*= takes a 24.8 fixed-point factor instead.
inline Vector3D Vector3D::operator*(s32 factor) const {
    return Vector3D(x * factor, y * factor, z * factor);
}

inline Vector3D& Vector3D::operator*=(s32 factor) {
    x = DIVIDE(x * factor, 0x100);
    y = DIVIDE(y * factor, 0x100);
    z = DIVIDE(z * factor, 0x100);
    return *this;
}

inline void Vector3D::reset() {
    x = 0;
    y = 0;
    z = 0;
}

// Not a member: the ROM has no out-of-line copy of it.
static inline void setVector(Vector3D& vector, s32 x, s32 y, s32 z) {
    vector.x = x;
    vector.y = y;
    vector.z = z;
}

#endif // VECTOR_3D_H
