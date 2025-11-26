# SAM2/SAM3 Video Segmentation Pipeline

A video segmentation pipeline using SAM2/SAM3 models and a text prompt (with GroundingDINO).

This implementation is adapted from:
- Cosmos-Transfer1 SAM2 implementation: [`cosmos-transfer1/cosmos_transfer1/auxiliary/sam2`](https://github.com/nvidia-cosmos/cosmos-transfer1/tree/main/cosmos_transfer1/auxiliary/sam2)
- SAM3's example notebook [`sam3_for_sam2_video_task_example.ipynb`](https://github.com/facebookresearch/sam3/blob/main/examples/sam3_for_sam2_video_task_example.ipynb)  

## Features

- Text-prompted video segmentation using SAM2/SAM3
- GroundingDINO object detection from text prompt (to provide initial bounding boxes to SAM*)
- Dump and visualize per-frame segmentation masks
- Support for multi-process batch processing of videos [Coming Soon]

## Installation

### Prerequisites

- Python 3.10 or higher
- CUDA 12.6 or higher
- Tested OS: Windows

### Setup Steps

1. **Create a new Conda environment:**

```bash
conda create -n sam_pipeline python=3.12
conda activate sam_pipeline
```

2. **Install PyTorch with CUDA support:**

```bash
pip install torch==2.7.0 torchvision torchaudio --index-url https://download.pytorch.org/whl/cu126
```

3. **Install SAM2 and SAM3 from within the submodules:**

```bash
cd sam2
pip install -e .

cd ../sam3
pip install -e .
cd ..
```
4. Install additional packages
```bash
pip install -r requirements.txt
```

**Note: If you see an error on Windows when installing `triton`, install with the provided Windows wheel**

```bash
pip install ./triton-3.0.0-cp312-cp312-win_amd64.whl
```

5. (Optional) Install additional dependencies for example notebooks or development:**

```bash
# For running example notebooks
cd sam2
pip install -e ".[notebooks]"

# For development
cd sam3
pip install -e ".[train,dev]"
```

## Usage

Run the segmentation pipeline using the example shell script:

```bash
bash run_sam_pipeline.sh
```


## Project Structure

- `sam_pipeline.py` - Main pipeline script
- `sam_model.py` - SAM model wrapper with the main segmentation API calls
- `sam_utils.py` - Helper functions for segmentation
- `segmentation_utils.py` - Additional segmentation utilities
- `assets/` - Example videos for testing


## TODO:
Discuss issues seen in installation and pipeline running
