#ifndef MODEL_3D_H
#define MODEL_3D_H

#include "global.h"
#include "vector_3d.h"

// src/model_3d.cpp has the implementation pragma. It emits the inline functions of this file
// in reverse order of definition, so their order matters. Include common.h before this file.
#pragma interface

// dword_3001038: the square root routine in IWRAM
#define SQRT ((int (*)(int))dword_3001038)

class Matrix3D;

extern "C" {
void sub_8135084(Matrix3D* matrix, s32 x, s32 y, s32 z);
void sub_8135110(Matrix3D* matrix, s32 x, s32 y, s32 z);
void sub_81352B4(Matrix3D* matrix, s32 x, s32 y, s32 z);
void sub_8135458(Matrix3D* matrix, s32 x, s32 y, s32 z);
}

// 4x4 matrix of 24.8 fixed-point numbers, for row vectors (the translation is in the last row).
class Matrix3D {
  public:
    s32 m00, m01, m02, m03;
    s32 m10, m11, m12, m13;
    s32 m20, m21, m22, m23;
    s32 m30, m31, m32, m33;

    Matrix3D();
    Matrix3D(const Matrix3D& other);
    Matrix3D(s32 a00, s32 a01, s32 a02, s32 a03, s32 a10, s32 a11, s32 a12, s32 a13, s32 a20,
             s32 a21, s32 a22, s32 a23, s32 a30, s32 a31, s32 a32, s32 a33);
    virtual ~Matrix3D();

    Matrix3D& operator=(const Matrix3D& other);
    Matrix3D& operator*=(const Matrix3D& other);
    void scale(const Vector3D& factors);
    void rotateZXY(const Vector3D& angles);
    void rotateYXZ(const Vector3D& angles);
    void translate(const Vector3D& offset);
    void reset() asm("sub_8135F40");
};

Matrix3D operator*(const Matrix3D& a, const Matrix3D& b) asm("sub_8134CAC");
Vector3D operator*(const Vector3D& vector, const Matrix3D& matrix) asm("sub_81361E4");

// Dot product.
inline s32 operator*(const Vector3D& a, const Vector3D& b) {
    return a.x * b.x + a.y * b.y + a.z * b.z;
}

// Sets result to the cross product of a and b.
inline Vector3D& crossProduct(Vector3D& result, const Vector3D& a, const Vector3D& b) {
    result = a % b;
    return result;
}

// Sets a to the cross product of a and b.
inline Vector3D& crossProduct(Vector3D& a, const Vector3D& b) {
    a = a % b;
    return a;
}

inline s32 length(const Vector3D& vector) {
    return SQRT(vector.x * vector.x + vector.y * vector.y + vector.z * vector.z);
}

// Makes the length of vector 0x100.
inline void normalize(Vector3D& vector) {
    s32 inverse = DIVIDE(0x10000, SQRT(vector.x * vector.x + vector.y * vector.y
                                       + vector.z * vector.z));

    vector.x = DIVIDE(vector.x * inverse, 0x100);
    vector.y = DIVIDE(vector.y * inverse, 0x100);
    vector.z = DIVIDE(vector.z * inverse, 0x100);
}

inline Vector3D& operator*=(Vector3D& vector, const Matrix3D& matrix) {
    vector = vector * matrix;
    return vector;
}

inline Vector3D operator*(const Vector3D& vector, const Matrix3D& matrix) {
    Vector3D result;

    result.x = vector.x * matrix.m00 + vector.y * matrix.m10 + vector.z * matrix.m20 + matrix.m30;
    result.y = vector.x * matrix.m01 + vector.y * matrix.m11 + vector.z * matrix.m21 + matrix.m31;
    result.z = vector.x * matrix.m02 + vector.y * matrix.m12 + vector.z * matrix.m22 + matrix.m32;
    return result;
}

inline Matrix3D::Matrix3D() {
    reset();
}

inline Matrix3D::Matrix3D(const Matrix3D& other) {
    m00 = other.m00;
    m01 = other.m01;
    m02 = other.m02;
    m03 = other.m03;
    m10 = other.m10;
    m11 = other.m11;
    m12 = other.m12;
    m13 = other.m13;
    m20 = other.m20;
    m21 = other.m21;
    m22 = other.m22;
    m23 = other.m23;
    m30 = other.m30;
    m31 = other.m31;
    m32 = other.m32;
    m33 = other.m33;
}

inline Matrix3D::Matrix3D(s32 a00, s32 a01, s32 a02, s32 a03, s32 a10, s32 a11, s32 a12, s32 a13,
                          s32 a20, s32 a21, s32 a22, s32 a23, s32 a30, s32 a31, s32 a32, s32 a33) {
    m00 = a00;
    m01 = a01;
    m02 = a02;
    m03 = a03;
    m10 = a10;
    m11 = a11;
    m12 = a12;
    m13 = a13;
    m20 = a20;
    m21 = a21;
    m22 = a22;
    m23 = a23;
    m30 = a30;
    m31 = a31;
    m32 = a32;
    m33 = a33;
}

inline Matrix3D::~Matrix3D() {
}

inline Matrix3D& Matrix3D::operator=(const Matrix3D& other) {
    m00 = other.m00;
    m01 = other.m01;
    m02 = other.m02;
    m03 = other.m03;
    m10 = other.m10;
    m11 = other.m11;
    m12 = other.m12;
    m13 = other.m13;
    m20 = other.m20;
    m21 = other.m21;
    m22 = other.m22;
    m23 = other.m23;
    m30 = other.m30;
    m31 = other.m31;
    m32 = other.m32;
    m33 = other.m33;
    return *this;
}

inline Matrix3D operator+(const Matrix3D& a, const Matrix3D& b) {
    return Matrix3D(a.m00 + b.m00, a.m01 + b.m01, a.m02 + b.m02, a.m03 + b.m03,
                    a.m10 + b.m10, a.m11 + b.m11, a.m12 + b.m12, a.m13 + b.m13,
                    a.m20 + b.m20, a.m21 + b.m21, a.m22 + b.m22, a.m23 + b.m23,
                    a.m30 + b.m30, a.m31 + b.m31, a.m32 + b.m32, a.m33 + b.m33);
}

inline Matrix3D& Matrix3D::operator*=(const Matrix3D& other) {
    *this = *this * other;
    return *this;
}

inline void Matrix3D::scale(const Vector3D& factors) {
    sub_8135084(this, factors.x, factors.y, factors.z);
}

// Rotates around the Z, X and Y axes, in that order.
inline void Matrix3D::rotateZXY(const Vector3D& angles) {
    sub_8135110(this, angles.x, angles.y, angles.z);
}

// Rotates around the Y, X and Z axes, in that order.
inline void Matrix3D::rotateYXZ(const Vector3D& angles) {
    sub_81352B4(this, angles.x, angles.y, angles.z);
}

inline void Matrix3D::translate(const Vector3D& offset) {
    sub_8135458(this, offset.x, offset.y, offset.z);
}

// Makes this the identity matrix.
inline void Matrix3D::reset() {
    m00 = 0x100;
    m01 = 0;
    m02 = 0;
    m03 = 0;
    m10 = 0;
    m11 = 0x100;
    m12 = 0;
    m13 = 0;
    m20 = 0;
    m21 = 0;
    m22 = 0x100;
    m23 = 0;
    m30 = 0;
    m31 = 0;
    m32 = 0;
    m33 = 0x100;
}

struct Vertex3D {
    Vector3D position;
    Vector3D normal; // Average of the normals of the polygons that use the vertex
    s32 screenX;
    s32 screenY;
    s32 polygonCount; // Number of polygons that use the vertex
};

// Set if a vertex has a negative (untransformed) Z or the polygon faces away on the screen.
#define POLYGON_3D_HIDDEN 0x10

struct Polygon3D {
    s32 flags;
    u16 vertex0; // Indices in Model3D::vertices
    u16 vertex1;
    u16 vertex2;
    u16 field_A;
    s32 depth;
    Vector3D normal;
};

// The data Model3D::setGeometry makes a Vertex3D from.
struct VertexData3D {
    s32 x;
    s32 y;
    s32 z;
};

// The data Model3D::setGeometry makes a Polygon3D from.
struct PolygonData3D {
    u16 vertex0;
    u16 vertex1;
    u16 vertex2;
    u16 field_6; // Polygon3D::field_A
};

// Node of a 3D model: its transform, vertices and polygons. Owns its children and next siblings.
class Model3D {
  public:
    Model3D* parent;
    Model3D* next;  // Next sibling
    Model3D* child; // First child
    Vector3D scale;
    Vector3D rotation; // Angles, 256 per turn
    Vector3D position;
    Matrix3D localTransform;
    Matrix3D transform; // localTransform * the transform passed to updateTransform
    s32 vertexCount;
    Vertex3D* vertices;
    s32 polygonCount;
    Polygon3D* polygons;

    Model3D();
    ~Model3D();
    void setGeometry(s32 vertexCount, s32* vertexData, s32 polygonCount,
                     PolygonData3D** polygonData);
    void updateTransform(const Matrix3D& parentTransform) asm("sub_8135934");
    void sub_8135F20() asm("sub_8135F20");
};

// Visits the siblings and children, but does nothing with them.
inline void Model3D::sub_8135F20() {
    if (next != NULL) {
        next->sub_8135F20();
    }
    if (child != NULL) {
        child->sub_8135F20();
    }
}

class Camera3D {
  public:
    s32 field_0;
    s32 field_4;
    Vector3D field_8;
    Vector3D field_1C;
    Vector3D field_30;
    Vector3D field_44;
    Matrix3D transform;

    Camera3D() {
    }
    ~Camera3D() {
    }
    void sub_8135EA4() {
    }
};

class Light3D {
  public:
    s32 field_0;
    Vector3D field_4;
    Vector3D field_18;
    Vector3D field_2C;
    Matrix3D field_40;

    Light3D() {
    }
    ~Light3D() {
    }
    void sub_8135E30() {
    }
};

// Tree of models with the camera and light they are seen with.
class Scene3D {
  public:
    Camera3D* camera;
    Light3D* light;
    s32 modelCount; // Number of models added with addModel
    Model3D* root;
    Matrix3D field_10;

    Scene3D();
    ~Scene3D();
    void updateTransforms();
    void sub_8135DC8();
    void addModel(Model3D* model);
};

#endif // MODEL_3D_H
