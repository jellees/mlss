#pragma implementation "model_3d.h"
#pragma implementation "vector_3d.h"

#include "global.h"
#include "common.h"
#include "heap.h"
#include "model_3d.h"

#define SIN(angle) (word_8198504[(angle) & 0xFF] / 64)
#define COS(angle) (word_8198584[(angle) & 0xFF] / 64)

// sub_8134CAC
Matrix3D operator*(const Matrix3D& a, const Matrix3D& b) {
    return Matrix3D(a.m00 * b.m00 + a.m01 * b.m10 + a.m02 * b.m20 + a.m03 * b.m30,
                    a.m00 * b.m01 + a.m01 * b.m11 + a.m02 * b.m21 + a.m03 * b.m31,
                    a.m00 * b.m02 + a.m01 * b.m12 + a.m02 * b.m22 + a.m03 * b.m32,
                    a.m00 * b.m03 + a.m01 * b.m13 + a.m02 * b.m23 + a.m03 * b.m33,
                    a.m10 * b.m00 + a.m11 * b.m10 + a.m12 * b.m20 + a.m13 * b.m30,
                    a.m10 * b.m01 + a.m11 * b.m11 + a.m12 * b.m21 + a.m13 * b.m31,
                    a.m10 * b.m02 + a.m11 * b.m12 + a.m12 * b.m22 + a.m13 * b.m32,
                    a.m10 * b.m03 + a.m11 * b.m13 + a.m12 * b.m23 + a.m13 * b.m33,
                    a.m20 * b.m00 + a.m21 * b.m10 + a.m22 * b.m20 + a.m23 * b.m30,
                    a.m20 * b.m01 + a.m21 * b.m11 + a.m22 * b.m21 + a.m23 * b.m31,
                    a.m20 * b.m02 + a.m21 * b.m12 + a.m22 * b.m22 + a.m23 * b.m32,
                    a.m20 * b.m03 + a.m21 * b.m13 + a.m22 * b.m23 + a.m23 * b.m33,
                    a.m30 * b.m00 + a.m31 * b.m10 + a.m32 * b.m20 + a.m33 * b.m30,
                    a.m30 * b.m01 + a.m31 * b.m11 + a.m32 * b.m21 + a.m33 * b.m31,
                    a.m30 * b.m02 + a.m31 * b.m12 + a.m32 * b.m22 + a.m33 * b.m32,
                    a.m30 * b.m03 + a.m31 * b.m13 + a.m32 * b.m23 + a.m33 * b.m33);
}

// Scales matrix.
void sub_8135084(Matrix3D* matrix, s32 x, s32 y, s32 z) {
    *matrix *= Matrix3D(x, 0, 0, 0,
                        0, y, 0, 0,
                        0, 0, z, 0,
                        0, 0, 0, 0x100);
}

// Rotates matrix around the Z, X and Y axes, in that order.
void sub_8135110(Matrix3D* matrix, s32 x, s32 y, s32 z) {
    s32 sinX = SIN(x);
    s32 cosX = COS(x);
    s32 sinY = SIN(y);
    s32 cosY = COS(y);
    s32 sinZ = SIN(z);
    s32 cosZ = COS(z);
    Matrix3D rotationX(0x100, 0, 0, 0,
                       0, cosX, sinX, 0,
                       0, -sinX, cosX, 0,
                       0, 0, 0, 0x100);
    Matrix3D rotationY(cosY, 0, -sinY, 0,
                       0, 0x100, 0, 0,
                       sinY, 0, cosY, 0,
                       0, 0, 0, 0x100);
    Matrix3D rotationZ(cosZ, sinZ, 0, 0,
                       -sinZ, cosZ, 0, 0,
                       0, 0, 0x100, 0,
                       0, 0, 0, 0x100);

    *matrix *= rotationZ * rotationX * rotationY;
}

// Rotates matrix around the Y, X and Z axes, in that order.
void sub_81352B4(Matrix3D* matrix, s32 x, s32 y, s32 z) {
    s32 sinX = SIN(x);
    s32 cosX = COS(x);
    s32 sinY = SIN(y);
    s32 cosY = COS(y);
    s32 sinZ = SIN(z);
    s32 cosZ = COS(z);
    Matrix3D rotationX(0x100, 0, 0, 0,
                       0, cosX, sinX, 0,
                       0, -sinX, cosX, 0,
                       0, 0, 0, 0x100);
    Matrix3D rotationY(cosY, 0, -sinY, 0,
                       0, 0x100, 0, 0,
                       sinY, 0, cosY, 0,
                       0, 0, 0, 0x100);
    Matrix3D rotationZ(cosZ, sinZ, 0, 0,
                       -sinZ, cosZ, 0, 0,
                       0, 0, 0x100, 0,
                       0, 0, 0, 0x100);

    *matrix *= rotationY * rotationX * rotationZ;
}

// Translates matrix.
void sub_8135458(Matrix3D* matrix, s32 x, s32 y, s32 z) {
    *matrix *= Matrix3D(0x100, 0, 0, 0,
                        0, 0x100, 0, 0,
                        0, 0, 0x100, 0,
                        x, y, z, 0x100);
}

// sub_81354E4
Model3D::Model3D() {
    parent = NULL;
    next = NULL;
    child = NULL;
    setVector(scale, 0, 0, 0);
    setVector(rotation, 0, 0, 0);
    setVector(position, 0, 0, 0);
    vertices = NULL;
    polygons = NULL;
    vertexCount = 0;
    polygonCount = 0;
}

// sub_813556C
Model3D::~Model3D() {
    if (next != NULL) {
        delete next;
        next = NULL;
    }
    if (child != NULL) {
        delete child;
        child = NULL;
    }
    if (vertices != NULL) {
        delete[] vertices;
        vertices = NULL;
    }
    if (polygons != NULL) {
        delete[] polygons;
        polygons = NULL;
    }
}

// 0x0813565C
// Copies the vertices and polygons, and calculates their normals.
// vertexData has the addresses of VertexData3D structs. Possible fake match: with a pointer type, the
// compiler keeps the address in a register instead of loading it again for each coordinate.
// heap_alloc doesn't store the element count that the destructor's delete[] expects before an array.
void Model3D::setGeometry(s32 vertexCount, s32* vertexData, s32 polygonCount,
                          PolygonData3D** polygonData) {
    s32 i;

    this->vertexCount = vertexCount;
    vertices = (Vertex3D*)heap_alloc(1, vertexCount * sizeof(Vertex3D), "T3DV");
    for (i = 0; i < this->vertexCount; i++) {
        vertices[i].position.x = ((VertexData3D*)vertexData[i])->x;
        vertices[i].position.y = ((VertexData3D*)vertexData[i])->y;
        vertices[i].position.z = ((VertexData3D*)vertexData[i])->z;
        setVector(vertices[i].normal, 0, 0, 0);
        vertices[i].polygonCount = 0;
    }

    this->polygonCount = polygonCount;
    polygons = (Polygon3D*)heap_alloc(1, polygonCount * sizeof(Polygon3D), "T3DP");
    for (i = 0; i < this->polygonCount; i++) {
        u16 a, b, c;
        s32 x1, y1, z1, x2, y2, z2;
        s32 x, y, z;
        s32 length;

        polygons[i].field_A = polygonData[i]->field_6;
        a = polygons[i].vertex0 = polygonData[i]->vertex0;
        b = polygons[i].vertex1 = polygonData[i]->vertex1;
        c = polygons[i].vertex2 = polygonData[i]->vertex2;

        x1 = vertices[b].position.x - vertices[a].position.x;
        y1 = vertices[b].position.y - vertices[a].position.y;
        z1 = vertices[b].position.z - vertices[a].position.z;
        x2 = vertices[c].position.x - vertices[b].position.x;
        y2 = vertices[c].position.y - vertices[b].position.y;
        z2 = vertices[c].position.z - vertices[b].position.z;
        x = y1 * z2 - z1 * y2;
        y = z1 * x2 - x1 * z2;
        z = x1 * y2 - y1 * x2;
        length = SQRT(x * x + y * y + z * z);
        x /= length;
        y /= length;
        z /= length;
        polygons[i].normal.x = x;
        polygons[i].normal.y = y;
        polygons[i].normal.z = z;

        vertices[a].normal.x += x;
        vertices[a].normal.y += y;
        vertices[a].normal.z += z;
        vertices[a].polygonCount++;
        vertices[b].normal.x += x;
        vertices[b].normal.y += y;
        vertices[b].normal.z += z;
        vertices[b].polygonCount++;
        vertices[c].normal.x += x;
        vertices[c].normal.y += y;
        vertices[c].normal.z += z;
        vertices[c].polygonCount++;
    }

    for (i = 0; i < this->vertexCount; i++) {
        s32 count = vertices[i].polygonCount;

        if (count != 0) {
            vertices[i].normal.x /= count;
            vertices[i].normal.y /= count;
            vertices[i].normal.z /= count;
        }
    }
}

// Updates the transforms of this model, its siblings and their children, and projects the vertices
// onto the screen.
void Model3D::updateTransform(const Matrix3D& parentTransform) {
    Vector3D point;
    s32 i;

    localTransform.reset();
    localTransform.scale(scale);
    localTransform.rotateZXY(rotation);
    localTransform.translate(position);
    transform = localTransform * parentTransform;

    for (i = 0; i < vertexCount; i++) {
        s32 factor;

        point = vertices[i].position * transform;
        factor = DIVIDE(400, point.z);
        vertices[i].screenX = point.x * factor + 120;
        vertices[i].screenY = 80 - point.y * factor;
    }

    for (i = 0; i < polygonCount; i++) {
        u16 a = polygons[i].vertex0;
        u16 b = polygons[i].vertex1;
        u16 c = polygons[i].vertex2;

        polygons[i].flags = 0;
        if (vertices[a].position.z < 0 || vertices[b].position.z < 0
            || vertices[c].position.z < 0) {
            polygons[i].flags |= POLYGON_3D_HIDDEN;
        } else if ((vertices[a].screenX - vertices[b].screenX)
                           * (vertices[c].screenY - vertices[a].screenY)
                       - (vertices[a].screenY - vertices[b].screenY)
                             * (vertices[c].screenX - vertices[a].screenX)
                   > 0) {
            polygons[i].flags |= POLYGON_3D_HIDDEN;
        } else {
            polygons[i].depth =
                (vertices[a].position.z + vertices[b].position.z + vertices[c].position.z) << 8;
        }
    }

    if (next != NULL) {
        next->updateTransform(transform);
    }
    if (child != NULL) {
        child->updateTransform(transform);
    }
}

// 0x08135BF8
Scene3D::Scene3D() {
    camera = new (1, "T3DC", 0) Camera3D;
    light = new (1, "T3DL", 0) Light3D;
    modelCount = 0;
    root = new (1, "T3DF", 0) Model3D;
}

// 0x08135CB0
Scene3D::~Scene3D() {
    if (camera != NULL) {
        delete camera;
        camera = NULL;
    }
    if (light != NULL) {
        delete light;
        light = NULL;
    }
    if (root != NULL) {
        delete root;
        modelCount = 0;
        root = NULL;
    }
}

// 0x08135D2C
void Scene3D::updateTransforms() {
    Matrix3D transform;

    transform.reset();
    if (camera != NULL) {
        transform = camera->transform;
    }
    if (root != NULL) {
        root->updateTransform(transform);
    }
}

// 0x08135DC8
void Scene3D::sub_8135DC8() {
    if (root != NULL) {
        root->sub_8135F20();
    }
}

// 0x08135DEC
// Adds model as the last child of the root, or as the root if there is none.
void Scene3D::addModel(Model3D* model) {
    if (root == NULL) {
        root = model;
        model->parent = NULL;
    } else {
        Model3D* last = root->child;

        if (last == NULL) {
            root->child = model;
            root->child->parent = root;
        } else {
            while (last->next != NULL) {
                last = last->next;
            }
            last->next = model;
            model->parent = last->parent;
        }
    }
    modelCount++;
}
