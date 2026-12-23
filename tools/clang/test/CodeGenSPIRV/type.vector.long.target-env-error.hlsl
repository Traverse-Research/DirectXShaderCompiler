// RUN: not %dxc -T cs_6_9 -E main -fcgl %s -spirv 2>&1 | FileCheck %s

// SPV_EXT_long_vector requires SPIR-V 1.3, which the default target
// environment (Vulkan 1.0) does not provide.

// CHECK: error: Vulkan 1.1 is required for vectors with more than 4 components but not permitted to use

[numthreads(1, 1, 1)]
void main() {
    vector<float, 8> a = 1.0;
}
