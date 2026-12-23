// RUN: %dxc -T cs_6_9 -E main -fspv-target-env=vulkan1.1 -fcgl %s -spirv | FileCheck %s

// dot() on vectors with more than 4 components: OpDot for floating-point
// vectors, a multiply and add per component for integer vectors.

RWStructuredBuffer<float> output;

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    vector<float, 6> a = (float)id.x;
    vector<float, 6> b = (float)id.y;
// CHECK:      [[a:%[0-9]+]] = OpLoad %v6float %a
// CHECK-NEXT: [[b:%[0-9]+]] = OpLoad %v6float %b
// CHECK-NEXT:     {{%[0-9]+}} = OpDot %float [[a]] [[b]]
    float f = dot(a, b);

    vector<int, 6> c = (int)id.x;
    vector<int, 6> d = (int)id.y;
// CHECK:      [[c:%[0-9]+]] = OpLoad %v6int %c
// CHECK-NEXT: [[d:%[0-9]+]] = OpLoad %v6int %d
// CHECK:      [[c5:%[0-9]+]] = OpCompositeExtract %int [[c]] 5
// CHECK-NEXT: [[d5:%[0-9]+]] = OpCompositeExtract %int [[d]] 5
// CHECK-NEXT: [[mul5:%[0-9]+]] = OpIMul %int [[c5]] [[d5]]
// CHECK:      {{%[0-9]+}} = OpIAdd %int {{%[0-9]+}} [[mul5]]
    int i = dot(c, d);

    output[0] = f + (float)i;
}
