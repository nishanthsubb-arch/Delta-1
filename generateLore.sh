#!/bin/bash
generateLore(){

	#read access to slang.txt
	while true; do
		str=$(shuf -n 1 slang.txt)
		len=${#str}
		n=$((RANDOM % len))
		w="${str:0:n}*${str:n+1}"
		word=$(echo "$w" | base64)
		time=$(date +%s)
		echo "$word" > "/opt/Bashrot_vault/.secret/$time"
		sleep 30s
	done
	

}
generateLore