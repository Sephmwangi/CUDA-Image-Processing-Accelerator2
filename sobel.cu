
#include <cuda_runtime.h>

__global__ void sobelKernel(unsigned char* input,
                            unsigned char* output,
                            int width,
                            int height) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;

    if (x > 0 && y > 0 && x < width - 1 && y < height - 1) {
        int idx = y * width + x;

        int gx = input[idx - width - 1] +
                 2 * input[idx - 1] +
                 input[idx + width - 1]
               - input[idx - width + 1]
               - 2 * input[idx + 1]
               - input[idx + width + 1];

        int gy = input[idx - width - 1] +
                 2 * input[idx - width] +
                 input[idx - width + 1]
               - input[idx + width - 1]
               - 2 * input[idx + width]
               - input[idx + width + 1];

        output[idx] = min(255, abs(gx) + abs(gy));
    }
}
