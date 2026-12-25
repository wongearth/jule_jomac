ffmpeg \
  -ss 00:00:01 -to 00:00:08 -i ssmp_007.mp4 \
  -ss 00:00:01 -to 00:00:08 -i vlp_007.mp4 \
  -ss 00:00:01 -to 00:00:08 -i nto_007.mp4 \
  -filter_complex "\
    [0:v]scale=640:360:force_original_aspect_ratio=decrease,pad=640:360:(ow-iw)/2:(oh-ih)/2,setsar=1[v0]; \
    [1:v]scale=640:360:force_original_aspect_ratio=decrease,pad=640:360:(ow-iw)/2:(oh-ih)/2,setsar=1[v1]; \
    [2:v]scale=640:360:force_original_aspect_ratio=decrease,pad=640:360:(ow-iw)/2:(oh-ih)/2,setsar=1[v2]; \
    [v0][v1]hstack=inputs=2[top]; \
    [v2]pad=1280:360:(ow-iw)/2:0:black[bottom]; \
    [top][bottom]vstack=inputs=2[v]" \
  -map "[v]" \
  -c:v libx264 -crf 20 -preset veryfast \
  output_grid_007.mp4



<!-- idx=$(printf "%03d" "$i") -->
idx=5
ffmpeg \
  -ss 00:00:01 -to 00:00:08 -i "ssmp_00${idx}.mp4" \
  -ss 00:00:01 -to 00:00:08 -i "vlp_00${idx}.mp4" \
  -ss 00:00:01 -to 00:00:08 -i "nto_00${idx}.mp4" \
  -filter_complex "\
    [0:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='SSMP':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6[v0]; \
    [1:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='VLP':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6[v1]; \
    [2:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='NTFPO':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6[v2]; \
    [v0][v1]hstack=inputs=2[top]; \
    [v2]pad=1280:360:(ow-iw)/2:0:black[bottom]; \
    [top][bottom]vstack=inputs=2[v]" \
  -map "[v]" \
  -c:v libx264 -crf 20 -preset veryfast \
  "output_grid_00${idx}.mp4"


Trim
idx=5
ffmpeg \
  -ss 00:00:02 -i "ssmp_${idx}.mp4" \
  -ss 00:00:01.5 -i "vlp_${idx}.mp4" \
  -ss 00:00:03 -i "nto_${idx}.mp4" \
  -filter_complex "\
    [0:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='SSMP':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6[v0]; \
    [1:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='VLP':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6[v1]; \
    [2:v]scale=640:360,setsar=1,drawtext=font='DejaVu Sans':text='NTO':x=15:y=15:fontsize=24:fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6[v2]; \
    [v0][v1]hstack=inputs=2[top]; \
    [v2]pad=1280:360:(ow-iw)/2:0:black[bottom]; \
    [top][bottom]vstack=inputs=2[v]" \
  -map "[v]" \
  -c:v libx264 -crf 20 -preset veryfast \
  "output_grid_${idx}.mp4"

