#include <stdio.h>
#include <iostream>

__device__ float fma_custom(float a, float b, float c) {
    float result;

    asm("fma.rn.f32 %0, %1, %2, %3;" : "=f"(result) : "f"(a), "f"(b), "f"(c));

    return result;
}
