#!/bin/bash

# Set your start trim times (in seconds) for each video
START1=0.1
START2=0.1
START3=0.1

for f in ssmp_*.mp4; do
  idx="${f#ssmp_}"
  idx="${idx%.mp4}"

  f1="ssmp_${idx}.mp4"
  f2="vlp_${idx}.mp4"
  f3="nto_${idx}.mp4"

  # 1. Get exact duration of each video after trimming from START to end
  tot1=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$f1")
  tot2=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$f2")
  tot3=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$f3")

  d1=$(awk "BEGIN {print $tot1 - $START1}")
  d2=$(awk "BEGIN {print $tot2 - $START2}")
  d3=$(awk "BEGIN {print $tot3 - $START3}")

  # Calculate freeze durations for the sequential phase
  hold1_end=$(awk "BEGIN {print $d2 + $d3}")
  hold2_start=$d1
  hold2_end=$d3
  hold3_start=$(awk "BEGIN {print $d1 + $d2}")

  # 2. Render the grid video
  ffmpeg -y \
    -ss "$START1" -i "$f1" \
    -ss "$START2" -i "$f2" \
    -ss "$START3" -i "$f3" \
    -filter_complex "\
      [0:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='SSMP':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6,split=2[a0][b0]; \
      [1:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='VLP':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6,split=2[a1][b1]; \
      [2:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='NTFPO':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6,split=2[a2][b2]; \
      \
      [a0]tpad=stop_mode=clone:stop_duration=${hold1_end}[seq0]; \
      [a1]tpad=start_mode=clone:start_duration=${hold2_start}:stop_mode=clone:stop_duration=${hold2_end}[seq1]; \
      [a2]tpad=start_mode=clone:start_duration=${hold3_start}[seq2]; \
      \
      [seq0][b0]concat=n=2:v=1:a=0[v0]; \
      [seq1][b1]concat=n=2:v=1:a=0[v1]; \
      [seq2][b2]concat=n=2:v=1:a=0[v2]; \
      \
      [v0][v1]hstack=inputs=2[top]; \
      [v2]pad=1280:360:(ow-iw)/2:0:black[bottom]; \
      [top][bottom]vstack=inputs=2[v]" \
    -map "[v]" \
    -c:v libx264 -crf 20 -preset veryfast \
    "output_grid_${idx}.mp4"
done
