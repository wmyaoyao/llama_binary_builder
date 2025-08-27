# Building llama.cpp for older CUDA versions

## Goal

This repository was created to build a `llama.cpp` binary compatible with older NVIDIA GPUs requiring CUDA 11.0.

## Problem

llama.cpp's latest versions only work with CUDA 12.x or newer. 
Attempting to build them with an older version like CUDA 11.0 will FAIL because of code changes and new features. 
**The only solution is to use CUDA 12.x.** 
Older CUDA versions simply won't work.

---

## Original Notes & Commands

The following notes are preserved for historical context.

### CUDA 11.0

-   **Dev Image:** `docker pull nvidia/cuda:11.0.3-cudnn8-devel`
-   **Runtime Image:** `docker pull nvidia/cuda:11.0.3-cudnn8-runtime`

#### 1. Build Docker Dev Environment

```bash
cd docker_buildenv
./build.sh
```

#### 2. Build Binary

Reference: [https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)

```bash
# Original attempt
#cmake -B build -DGGML_CUDA=ON -DCMAKE_CUDA_ARCHITECTURES=70
#cmake --build build --config Release -j$(nproc)

# Second attempt, disabling CURL
cmake -B build -DGGML_CUDA=ON -DCMAKE_CUDA_ARCHITECTURES=70 -DLLAMA_CURL=OFF
cmake --build build --config Release -j1
```

### Cuda 10.2

Reference: [https://github.com/ssbuild/docker-gpu](https://github.com/ssbuild/docker-gpu)

-   **Dev environment:** `docker pull xbuild/cuda:10.2-devel-ubuntu18.04`
-   **Runtime:** `docker pull xbuild/cuda:10.2-runtime-ubuntu18.04`