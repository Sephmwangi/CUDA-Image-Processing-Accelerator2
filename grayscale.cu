
#include <cuda_runtime.h>

__global__ void grayscaleKernel(unsigned char* input,
                                unsigned char* output,
                                int width,
                                int height) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;

    if (x < width && y < height) {
        int idx = (y * width + x) * 3;
        unsigned char r = input[idx];
        unsigned char g = input[idx + 1];
        unsigned char b = input[idx + 2];

        output[y * width + x] =
            (0.299f * r + 0.587f * g + 0.114f * b);
    }
}
