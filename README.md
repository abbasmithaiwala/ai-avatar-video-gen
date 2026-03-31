# AI Avatar Video Generation

Generate **unlimited** high-quality AI avatar videos from a single image and audio file using **WAN 2.1** and **InfiniteTalk** inside ComfyUI — for free, with results that rival or beat **HeyGen** and **Kling**, no $50–$100/month subscription required.

https://github.com/user-attachments/assets/demo-vid.mp4

> **Note:** If the video above doesn't render, see [demo-vid.mp4](demo-vid.mp4)

## Overview

This repo contains everything you need to run the pipeline:

- [avatar-video-gen.json](avatar-video-gen.json) — ComfyUI workflow
- [download-models.bash](download-models.bash) — script to download all required models
- [prompts.md](prompts.md) — prompt templates for generating avatar images
- [SETUP.md](SETUP.md) — full step-by-step setup guide

## Quick Start

### Requirements

- GPU: **RTX 5090 (32GB VRAM)** recommended, 96GB RAM
- No local GPU? Rent one on [vast.ai](https://vast.ai) using the **ComfyUI template**

### 1. Download Models

**vast.ai / ComfyUI template:**
```bash
# Run in Jupyter Terminal
bash download-models.bash
```

**Manual:** See the model table in [SETUP.md](SETUP.md#step-2-download-models) for direct download links and folder destinations.

### 2. Load the Workflow

Open ComfyUI, drag and drop [avatar-video-gen.json](avatar-video-gen.json) onto the canvas, then go to **Manager → Install Missing Custom Nodes**.

![ComfyUI Workflow](ComfyUI.png)

### 3. Prepare Inputs

| Input | How to get it |
|---|---|
| Avatar image | Generate with **Nana Banana Pro** via [Flow by Google](https://flow.google) (free). See [prompts.md](prompts.md) for prompt ideas. |
| Audio (`.mp3`) | Generate a script with any AI, then convert at [ttsmp3.com/ai](https://ttsmp3.com/ai) |

### 4. Run

1. Upload your `.mp3` to the **Load Audio** node
2. Upload your avatar image to the **Input Image** node
3. Set **Max Frames** = `25 × (audio length in seconds)` (25fps)
4. Click **Run**

---

For the full walkthrough including GPU rental setup, see [SETUP.md](SETUP.md).
