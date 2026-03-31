# =========================
# WAN SETUP SCRIPT
# =========================

BASE=/workspace/ComfyUI/models

echo "📁 Creating folder structure..."

# Create correct structure (matching workflow paths)
mkdir -p $BASE/diffusion_models/WanVideo/InfiniteTalk
mkdir -p $BASE/diffusion_models/MelBandRoformer
mkdir -p $BASE/vae/wanvideo
mkdir -p $BASE/text_encoders
mkdir -p $BASE/clip_vision
mkdir -p $BASE/loras/WanVideo/Lightx2v

# =========================
# DOWNLOAD MODELS
# =========================

echo "⬇️ Downloading models..."

# -------------------------
# WAN MAIN MODEL (480p)
# -------------------------
cd $BASE/diffusion_models
aria2c -c -x 16 -s 16 -k 1M \
-o wan2.1_i2v_480p_14B_fp8.safetensors \
"https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/diffusion_models/wan2.1_i2v_480p_14B_fp8_e4m3fn.safetensors"

# OPTIONAL 720p (heavy)
aria2c -c -x 16 -s 16 -k 1M \
-o wan2.1_i2v_720p_14B_fp8.safetensors \
"https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/diffusion_models/wan2.1_i2v_720p_14B_fp8_e4m3fn.safetensors"

# -------------------------
# INFINITE TALK
# -------------------------
cd $BASE/diffusion_models/WanVideo/InfiniteTalk
aria2c -c -x 16 -s 16 -k 1M \
-o Wan2_1-InfiniteTalk-Multi_fp8_e4m3fn_scaled_KJ.safetensors \
"https://huggingface.co/Kijai/WanVideo_comfy_fp8_scaled/resolve/main/InfiniteTalk/Wan2_1-InfiniteTalk-Multi_fp8_e4m3fn_scaled_KJ.safetensors"

# -------------------------
# MELBANDROFORMER (AUDIO)
# -------------------------
cd $BASE/diffusion_models/MelBandRoformer
aria2c -c -x 16 -s 16 -k 1M \
-o MelBandRoformer_fp16.safetensors \
"https://huggingface.co/Kijai/MelBandRoFormer_comfy/resolve/main/MelBandRoformer_fp16.safetensors"

# -------------------------
# VAE
# -------------------------
cd $BASE/vae/wanvideo
aria2c -c -x 16 -s 16 -k 1M \
-o Wan2_1_VAE_bf16.safetensors \
"https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/Wan2_1_VAE_bf16.safetensors"

# -------------------------
# TEXT ENCODER
# -------------------------
cd $BASE/text_encoders
aria2c -c -x 16 -s 16 -k 1M \
-o umt5-xxl-enc-bf16.safetensors \
"https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/umt5-xxl-enc-bf16.safetensors"

# -------------------------
# CLIP VISION
# -------------------------
cd $BASE/clip_vision
aria2c -c -x 16 -s 16 -k 1M \
-o clip_vision_h.safetensors \
"https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/clip_vision/clip_vision_h.safetensors"

# -------------------------
# LORA
# -------------------------
cd $BASE/loras/WanVideo/Lightx2v
aria2c -c -x 16 -s 16 -k 1M \
-o lightx2v.safetensors \
"https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/Lightx2v/lightx2v_I2V_14B_480p_cfg_step_distill_rank64_bf16.safetensors"

echo "🎉 DONE: All models downloaded correctly (no path issues)"