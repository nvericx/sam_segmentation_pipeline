#!/bin/bash

OUTPUT_ROOT=_outputs

run_sam_pipeline() {
    local sam_model=$1
    local prompt=$2
    local rgb_path=$3
    local output_path=$4
    
    # measure time taken
    start_time=$(date +%s)
    python sam_pipeline.py \
        --sam_model "$sam_model" \
        --mode prompt \
        --prompt "$prompt" \
        --input_video "$rgb_path" \
        --output_video "$output_path" \
        # --visualize

    
    end_time=$(date +%s)
    echo "Time taken: $((end_time - start_time)) seconds"
}

# Example: Segment Subway scene with vila prompt
GAME_NAME=Subway@Sequence_split_01

# RGB video path
rgb_folder=assets/$GAME_NAME
rgb_path=$rgb_folder/rgb.mp4

# get prompt from file
prompt_file=$rgb_folder/vila_output.txt
prompt=$(cat $prompt_file)
echo -e "prompt: \n$prompt"

# SAM2 or SAM3
SAM_MODEL="sam3"
SAM_MODEL="sam2"
# Output video path
output_path=$OUTPUT_ROOT/${GAME_NAME//@/_}_${SAM_MODEL}_seg.mp4

run_sam_pipeline "$SAM_MODEL" "$prompt" "$rgb_path" "$output_path"

