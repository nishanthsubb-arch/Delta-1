#!/bin/bash
collectTax(){

	 
	for user in /home/bashers/*;
	do
		name=$(basename "$user")
		memory=$(du -sk "$name" | awk '{print $1}')
		if [ memory -ge 5000 ] ; then
			find '$user' -type f -printf ' %TY-%Tm-%Td , %kb ,%p\n' | sort > files.csv
			sed '/0 KB/d' files.csv | head -3 > delete.csv
			awk '{print $3}' delete.csv | rm -f
			for file in $(awk '{print $3}' delete.csv ); 
			do
				
				rm -f "$file"
				echo "[$(date '+%Y-%m-%d %H:%M:%S')] | $user | $(awk '{print $2}' file.csv) | $file" >> tax.log
			done
		fi
	
	
		echo " $name		-	 $(sed "/$name/!d" log.csv | awk -F '|' '{sum += $3} END {print sum}') " >> taxboard.txt 


	done			
	setfacl -m g:guards:r-- tax.log
	setfacl -m g:wardens:r-- tax.log
	setfacl -m g:bashers:--- tax.log	
	sort taxboard.txt
}

	