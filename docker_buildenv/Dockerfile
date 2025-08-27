#FROM xbuild/cuda:10.2-devel-ubuntu18.04
FROM nvidia/cuda:11.0.3-cudnn8-devel

# FIX NIVIDA apt key
RUN apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2004/x86_64/3bf863cc.pub || true

# Avoid tzdata interactive prompt
ENV DEBIAN_FRONTEND=noninteractive TZ=Etc/UTC

RUN apt-get update && apt-get install -y \
    git build-essential wget \
    libssl-dev \	
    cmake \	
    && rm -rf /var/lib/apt/lists/*

# Install a newer version of CMake
RUN wget https://github.com/Kitware/CMake/releases/download/v3.24.0/cmake-3.24.0.tar.gz \
    && tar -zxvf cmake-3.24.0.tar.gz \
    && cd cmake-3.24.0 \
    && ./bootstrap \
    && make -j1 \
    && make install \
    && ln -sf /usr/local/bin/cmake /usr/bin/cmake \
    && cd .. \
    && rm -rf cmake-3.24.0 cmake-3.24.0.tar.gz

#    && make -j$(nproc) \

## Build llama.cpp
# WORKDIR /workspace
# RUN git clone https://github.com/ggerganov/llama.cpp
# WORKDIR /workspace/llama.cpp
# RUN cmake -B build -DGGML_CUDA=ON -DCMAKE_CUDA_ARCHITECTURES=70
# RUN cmake --build build --config Release -j$(nproc)
