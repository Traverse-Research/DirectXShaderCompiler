// RUN: %dxc -T cs_6_9 -E main -fspv-target-env=vulkan1.1 -fspv-debug=vulkan-with-source -fcgl %s -spirv | FileCheck %s

// DebugTypeVector allows at most 4 components, so vectors with more components
// are described as arrays.

// CHECK:      [[set:%[0-9]+]] = OpExtInstImport "NonSemantic.Shader.DebugInfo.100"
// CHECK:    [[float:%[0-9]+]] = OpExtInst %void [[set]] DebugTypeBasic {{%[0-9]+}} %uint_32 %uint_3 %uint_0
// CHECK-DAG: {{%[0-9]+}} = OpExtInst %void [[set]] DebugTypeVector [[float]] %uint_4
// CHECK-DAG: {{%[0-9]+}} = OpExtInst %void [[set]] DebugTypeArray [[float]] %uint_8
// CHECK-NOT: DebugTypeVector [[float]] %uint_8

[numthreads(1, 1, 1)]
void main() {
    vector<float, 4> a = 1.0;
    vector<float, 8> b = 2.0;
}
