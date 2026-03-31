# AI Avatar Video Generation — Setup Guide

## Prerequisites

- A GPU with sufficient specs (recommended: **RTX 5090, 32GB VRAM, 96GB RAM**)
- If you don't have local hardware, rent a GPU via [vast.ai](https://vast.ai) or a similar service

---

## Step 1: Rent a GPU (Skip if using local hardware)

1. Sign up at [vast.ai](https://vast.ai)
2. Add credits to your wallet
3. Select the **ComfyUI** template
4. Choose an instance — recommended: **RTX 5090 (32GB VRAM), 96GB RAM**
5. Set **Container Disk Space to 100–200 GB** (models require significant storage, this cannot be changed after renting)
6. Click **Rent** to provision the instance
7. Go to **Instances** in the sidebar and wait for the instance to become ready
8. Click **Connect** to open the dashboard

---

## Step 2: Download Models

### Option A — vast.ai with ComfyUI Template (Recommended)

1. Open **Jupyter Terminal** from the ComfyUI dashboard
2. Copy and run the script from [download-models.bash](download-models.bash) — it handles everything automatically
3. The script creates the folder structure under `/workspace/ComfyUI/models/` and downloads all models into the correct locations

### Option B — Manual Download (Local or Custom Setup)

Download each model and place it in the corresponding folder under your ComfyUI `models/` directory:

| Model | Download | Destination |
|---|---|---|
| WAN 2.1 I2V 480p (main) | [wan2.1_i2v_480p_14B_fp8.safetensors](https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/diffusion_models/wan2.1_i2v_480p_14B_fp8_e4m3fn.safetensors) | `models/diffusion_models/` |
| WAN 2.1 I2V 720p *(optional, heavy)* | [wan2.1_i2v_720p_14B_fp8.safetensors](https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/diffusion_models/wan2.1_i2v_720p_14B_fp8_e4m3fn.safetensors) | `models/diffusion_models/` |
| InfiniteTalk | [Wan2_1-InfiniteTalk-Multi_fp8_e4m3fn_scaled_KJ.safetensors](https://huggingface.co/Kijai/WanVideo_comfy_fp8_scaled/resolve/main/InfiniteTalk/Wan2_1-InfiniteTalk-Multi_fp8_e4m3fn_scaled_KJ.safetensors) | `models/diffusion_models/WanVideo/InfiniteTalk/` |
| MelBandRoformer (audio) | [MelBandRoformer_fp16.safetensors](https://huggingface.co/Kijai/MelBandRoFormer_comfy/resolve/main/MelBandRoformer_fp16.safetensors) | `models/diffusion_models/MelBandRoformer/` |
| VAE | [Wan2_1_VAE_bf16.safetensors](https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/Wan2_1_VAE_bf16.safetensors) | `models/vae/wanvideo/` |
| Text Encoder | [umt5-xxl-enc-bf16.safetensors](https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/umt5-xxl-enc-bf16.safetensors) | `models/text_encoders/` |
| CLIP Vision | [clip_vision_h.safetensors](https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/clip_vision/clip_vision_h.safetensors) | `models/clip_vision/` |
| LoRA (Lightx2v) | [lightx2v.safetensors](https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/Lightx2v/lightx2v_I2V_14B_480p_cfg_step_distill_rank64_bf16.safetensors) | `models/loras/WanVideo/Lightx2v/` |

> After placing the files, restart ComfyUI and the models will appear in the **Model Library** in the sidebar.

---

## Step 3: Set Up ComfyUI Workflow

1. From the dashboard, open **ComfyUI**
2. Drag and drop the [ai-avatar-video-gen.json](ai-avatar-video-gen.json) workflow file into the ComfyUI canvas
3. Open **Manager** and select **Install Missing Custom Nodes** to install any required nodes

---

## Step 4: Generate an Avatar Image

1. Use **Nana Banana Pro** to generate a high-quality avatar photo
   - Free option: use **Flow by Google** (most guides recommend Higgsfield AI, but Flow is free)
2. Refer to [prompts.md](prompts.md) for prompt suggestions to generate a high-quality avatar

---

## Step 5: Generate the Audio

1. Write or generate a script for your video using any AI model
2. You can go to [ttsmp3.com/ai](https://ttsmp3.com/ai), paste your script, select a voice model, and download the `.mp3` for free

---

## Step 6: Generate the Video

1. In ComfyUI, find the **Load Audio** node and upload your `.mp3` file
2. Find the **Input Image** node and upload your avatar image
3. Set **Max Frames** to: `25 × (audio length in seconds)` — the video is generated at 25fps
4. Find the **WanVideo TextEncode Cached** node and update the prompt if required.
5. Click **Run** and wait for your AI avatar video to be generated
