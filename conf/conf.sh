# Designed to be sourced by other scripts, not executed directly.

LABELING_IMAGE="githcr.io/bilybag2/prompt-labeling:latest"
LABELING_CONTAINER_NAME="prompt-labeling"

# Get NVIDIA GPU model: lspci | grep -i nvidia
# Or use: nvidia-smi --query-gpu=name --format=csv,noheader

GPU_MODEL=`nvidia-smi --query-gpu=name --format=csv,noheader`

if [[ $GPU_MODEL == *"RTX 4090"* ]]; then
    LABELING_FROM_IMAGE="nvidia/cuda:13.0.2-runtime-ubuntu24.04"
elif [[ $GPU_MODEL == *"RTX 4080"* ]]; then
    LABELING_FROM_IMAGE="nvidia/cuda:13.0.2-runtime-ubuntu24.04"
elif [[ $GPU_MODEL == *"RTX 4050"* ]]; then
    LABELING_FROM_IMAGE="nvidia/cuda:13.0.2-runtime-ubuntu24.04"
elif [[ $GPU_MODEL == *"RTX 3090"* ]]; then
    LABELING_FROM_IMAGE="nvidia/cuda:11.8.0-cudnn8-devel-ubuntu22.04"
else
    echo "Warning: Unrecognized GPU model '$GPU_MODEL'. Defaulting to CUDA 11.8 image."
    LABELING_FROM_IMAGE="nvidia/cuda:11.8.0-cudnn8-devel-ubuntu22.04"
fi

