# Base: RunPod ComfyUI worker with FLUX.1-dev-fp8 pre-installed
FROM runpod/worker-comfyui:5.5.1-flux1-dev-fp8

# Install IP-Adapter Flux custom node (Shakker-Labs / InstantX)
RUN cd /comfyui/custom_nodes && \
    git clone https://github.com/Shakker-Labs/ComfyUI-IPAdapter-Flux.git && \
    cd ComfyUI-IPAdapter-Flux && \
    pip install -r requirements.txt

# Download IP-Adapter model for FLUX (~5.3 GB)
RUN mkdir -p /comfyui/models/ipadapter-flux && \
    wget -q --show-progress -O /comfyui/models/ipadapter-flux/ip-adapter.bin \
      https://huggingface.co/InstantX/FLUX.1-dev-IP-Adapter/resolve/main/ip-adapter.bin

# Pre-download SigLIP CLIP vision model (avoids cold start delay)
RUN python -c "\
from transformers import SiglipVisionModel, SiglipImageProcessor; \
SiglipVisionModel.from_pretrained('google/siglip-so400m-patch14-384'); \
SiglipImageProcessor.from_pretrained('google/siglip-so400m-patch14-384')"