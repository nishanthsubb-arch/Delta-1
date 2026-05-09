#!/bin/bash
verifyHeist(){

	for user in /home/bashers/*; do
		
		name=$(basename "$user")
		for file in "$user/Drop_Zone"; do
			contents=$(cat "$file")
			if [ grep -qix "$content" slang.txt ] ; then
				wall "$name 's heist was a success!!"
				echo "$(date '+%Y-%m-%d %H:%M:%S') 	|	 $name" >> heist.log
			fi
		done
	done	
		

}