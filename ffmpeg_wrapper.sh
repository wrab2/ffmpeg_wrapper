#! /bin/sh

codec="av1_qsv" 
default_filename="a"
container="mp4"

echo $(pwd)
echo "    $1"

command="ffmpeg"
read -p "from: " from
if [[ "$from" != ""  ]]; then
	command="$command -ss $from"
fi

read -p "  to: " to
if [[ "$to" != "" ]]; then
	command="$command -to $to"
fi

command="$command -i \"$1\""

read -p "name: " filename
filename=${filename:-"a"}

#mic
if [[ "$filename" == *"mic_"* ]]; then 
  command="$command -map 0:v -map 0:a:1"
  filename="${filename/mic_/}"
fi

#mute
command="$command -c:v $codec"
if [[ "$filename" == *"mute_"* ]]; then
	command="$command -an"
	filename="${filename/mute_/}"
else
	command="$command -c:a libopus"
fi

if [[ "$filename" = "" ]]; then
  filename="$default_filename"
fi
command="$command \"$filename.$container\""
echo $command
eval "$command"
read -p "end.." #to hold the terminal open
