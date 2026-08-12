
cmake_minimum_required(VERSION 3.18)
project(CUDAImageProcessing LANGUAGES CXX CUDA)

set(CMAKE_CXX_STANDARD 17)

add_executable(
    cuda_image_processing
    src/main.cpp
    src/grayscale.cu
    src/sobel.cu
)
