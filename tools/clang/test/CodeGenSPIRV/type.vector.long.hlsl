// RUN: %dxc -T cs_6_9 -E main -fspv-target-env=vulkan1.1 -fcgl -enable-16bit-types %s -spirv | FileCheck %s
// RUN: %dxc -T cs_6_9 -E main -fspv-target-env=vulkan1.1 -fcgl -enable-16bit-types -DSHORT %s -spirv | FileCheck %s --check-prefix=SHORT

// Vectors with more than 4 components need SPV_EXT_long_vector. Shaders that
// only use core vector sizes must not declare it.

// CHECK: OpCapability LongVectorEXT
// CHECK: OpExtension "SPV_EXT_long_vector"

// SHORT-NOT: LongVectorEXT
// SHORT-NOT: SPV_EXT_long_vector

#ifdef SHORT
#define N 4
#else
#define N 5
#endif

[numthreads(1, 1, 1)]
void main() {
// CHECK-DAG: %v5float = OpTypeVector %float 5
// CHECK-DAG: %_ptr_Function_v5float = OpTypePointer Function %v5float
// SHORT-DAG: %v4float = OpTypeVector %float 4
    vector<float, N> a;

#ifndef SHORT
// CHECK-DAG: %v8int = OpTypeVector %int 8
    vector<int, 8> b;
// CHECK-DAG: %v16half = OpTypeVector %half 16
    vector<float16_t, 16> c;
// CHECK-DAG: %v7bool = OpTypeVector %bool 7
    vector<bool, 7> d;
// CHECK-DAG: %v1024uint = OpTypeVector %uint 1024
    vector<uint, 1024> e;

// The same type is only declared once.
// CHECK-NOT: OpTypeVector %int 8
    vector<int, 8> f;
#endif
}
