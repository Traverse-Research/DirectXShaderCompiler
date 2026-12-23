// RUN: %dxc -T cs_6_9 -E main -fspv-target-env=vulkan1.1 -fcgl %s -spirv | FileCheck %s

// Vectors with more than 4 components use the same instructions as the core
// vector sizes.

RWStructuredBuffer<float> output;

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
// CHECK: OpCompositeConstruct %v8float
    vector<float, 8> a = (float)id.x;
    vector<float, 8> b = {1, 2, 3, 4, 5, 6, 7, 8};

// CHECK: OpFAdd %v8float
// CHECK: OpFMul %v8float
    vector<float, 8> c = a + b;
    c = c * b;

// CHECK: OpFOrdGreaterThan %v8bool
// CHECK: OpSelect %v8float
    vector<bool, 8> m = a > b;
    c = select(m, a, c);

// CHECK: OpAny %bool
    bool anyGreater = any(m);

// CHECK: OpConvertFToS %v8int
    vector<int, 8> i = (vector<int, 8>)c;

// CHECK: OpExtInst %v8float {{%[0-9]+}} Sqrt
// CHECK: OpExtInst %v8float {{%[0-9]+}} NMax
    c = max(sqrt(c), a);

// CHECK: OpAccessChain %_ptr_Function_float %c %uint_7
    output[0] = c[7] + (float)i[0] + (anyGreater ? 1.0 : 0.0);
}
