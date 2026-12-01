Script-wrapper for FFmpeg for hardware accelerated trimming of videos, you only need to type in 3 things
![](./showcase.png)
## thunar setup
Edit -> Configure custom actions... -> `+`\
in Appearance Condition tab check Video Files

Basic tab\
name is what the right click entry will be called\
icon is well what the icon for it will look like\
For the command, the underlying command that I use is
```sh
kitty -d %d ~/Documents/scripts/ffmpeg_wrapper.sh \"%n\"
```
where `kitty` is my terminal and `~/Documents/scripts/ffmpeg_wrapper.sh` is the location of the script. It should work as is with floating window managers like the one in KDE.

However in Hyprland I want it to float and not appear in a random shape, so the way to do it is through dispatchers
```sh
hyprctl dispatch 'hl.dsp.exec_cmd("kitty -d %d ~/Documents/scripts/ffmpeg_wrapper.sh \"%n\"", { float = true, size = {800, 600} })' 
```


## how to use
Either through a right click menu as described above or by typing 
```
./ffmpeg_wrapper.sh path/to/the/video.mp4
```
in prompts type in the start and end times
if left empty it uses start and/or end of the file

if you name the file `mute_`ASD
it will delete the audio track and name the resulting file ASD

if you name it `mic_`ASD it will use the 2nd audio track instead and name the resulting file ASD. The big assumption here is that the 2nd audio track is where you decided to make your recording software mix in microphone audio to the same audio as track 1.

## Options

change variables in the script based on your graphics card brand and preference


`codec="av1_qsv"`\
here's what you likely want for it

|option | gpu brand|
|------|-----|
|av1_nvenc| NVIDIA|
|av1_amf|   AMD|
|av1_qsv|   Intel|
|libx264|   this will work if nothing else does

`default_filename="a"`\
used when the name is not specified

`container="mp4"`\
can be changed but `mp4` is the most compatible