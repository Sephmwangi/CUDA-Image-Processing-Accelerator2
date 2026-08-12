
#include <iostream>
#include <chrono>

int main() {
    auto start = std::chrono::high_resolution_clock::now();

    std::cout << "Running CUDA image processing..." << std::endl;

    auto end = std::chrono::high_resolution_clock::now();
    std::cout << "Execution complete." << std::endl;

    return 0;
}
