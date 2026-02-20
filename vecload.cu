#include <stdio.h>
#include <iostream>

__device__ void load_vector(float* ptr, float4& vec) {
    asm("ld.global.v4.f32 {%0, %1, %2, %3}, [%4];" 
    : "=f"(vec.x), "=f"(vec.y), "=f"(vec.z), "=f"(vec.w) 
    : "l"(ptr));
}
