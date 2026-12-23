// RUN: not %dxc -T cs_6_9 -E main -fspv-target-env=vulkan1.1 -fcgl -fspv-extension=SPV_KHR_16bit_storage %s -spirv 2>&1 | FileCheck %s

// CHECK: error: SPIR-V extension 'SPV_EXT_long_vector' required for vectors with more than 4 components but not permitted to use

[numthreads(1, 1, 1)]
void main() {
    vector<float, 8> a = 1.0;
}
