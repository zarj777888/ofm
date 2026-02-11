#!/bin/bash

# Set the base directory for ComfyUI
COMFYUI_DIR="/ComfyUI"

# Function to download if file doesn't exist
download_if_not_exists() {
    local url="$1"
    local output="$2"
    if [ -n "$output" ]; then
        if [ ! -f "$output" ]; then
            wget -O "$output" "$url"
        else
            echo "File $output already exists, skipping download."
        fi
    else
        local filename=$(basename "$url")
        if [ ! -f "$filename" ]; then
            wget "$url"
        else
            echo "File $filename already exists, skipping download."
        fi
    fi
}

# Download diffusion models
cd "$COMFYUI_DIR/models/diffusion_models" || { echo "Directory not found: $COMFYUI_DIR/models/diffusion_models"; exit 1; }
download_if_not_exists "https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/diffusion_models/z_image_turbo_bf16.safetensors"

# Download LoRAs
cd "$COMFYUI_DIR/models/loras" || { echo "Directory not found: $COMFYUI_DIR/models/loras"; exit 1; }
download_if_not_exists "https://huggingface.co/zarj777/bl0nde/resolve/main/bl0nde.safetensors"
download_if_not_exists "https://huggingface.co/zarj777/k0trin/resolve/main/k0trin.safetensors"
# For the civitai one, use -c --content-disposition to handle resume and filename
if [ ! -f "model.safetensors" ]; then  # Assuming it downloads as model.safetensors; adjust if needed
    wget -c --content-disposition "https://civitai.com/api/download/models/2206377?token=e755d381c4f008c2a0f23acebdeacfcd"
else
    echo "CivitAI model already exists, skipping download."
fi

# Download text encoders
cd "$COMFYUI_DIR/models/text_encoders" || { echo "Directory not found: $COMFYUI_DIR/models/text_encoders"; exit 1; }
download_if_not_exists "https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/text_encoders/qwen_3_4b.safetensors"

# Download VAE
cd "$COMFYUI_DIR/models/vae" || { echo "Directory not found: $COMFYUI_DIR/models/vae"; exit 1; }
download_if_not_exists "https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/vae/ae.safetensors"

# Download ControlNet
cd "$COMFYUI_DIR/models/controlnet" || { echo "Directory not found: $COMFYUI_DIR/models/controlnet"; exit 1; }
download_if_not_exists "https://huggingface.co/alibaba-pai/Z-Image-Turbo-Fun-Controlnet-Union/resolve/main/Z-Image-Turbo-Fun-Controlnet-Union.safetensors"

# Download upscale models
cd "$COMFYUI_DIR/models/upscale_models" || { echo "Directory not found: $COMFYUI_DIR/models/upscale_models"; exit 1; }
download_if_not_exists "https://huggingface.co/lokCX/4x-Ultrasharp/resolve/main/4x-UltraSharp.pth" "4x-UltraSharp.pth"

# Install pip packages to fix launch errors
/opt/venv/bin/python3 -m pip install sqlalchemy
/opt/venv/bin/python3 -m pip install -r "$COMFYUI_DIR/requirements.txt"

echo "Setup completed!"
