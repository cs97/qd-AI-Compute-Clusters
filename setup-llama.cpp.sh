#!/bin/sh

REPO_DIR="llama.cpp"
REPO_URL="git@github.com:ggml-org/llama.cpp.git"

if [ -d "$REPO_DIR" ]; then
    echo "The directory '$REPO_DIR' already exists."
	cd $REPO_DIR
	git pull
	rm -rf build/
else
    echo "Cloning llama.cpp via SSH..."
    git clone "$REPO_URL"
	cd "$REPO_DIR"
fi

echo "Compiling llama.cpp..."

cmake -B build -DGGML_VULKAN=1 -DGGML_RPC=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release -j"$(nproc)"

echo "Done! llama.cpp has been successfully set up and compiled."
