#!/bin/bash
score(){
	
	cat leaderboard.txt > preleaderboard.txt
	clutcher=(tail -1 heist.log | awk -F'|' '{print $2}')
	active=$(getent group bashers | awk -F: '{print $4}' | tr ',' '\n' | grep -v '^$' | wc -l)

	for user in /home/bashers/*; do
		name=$(basename "$user")
		
		j=$(sed -n "/$name/p" heist.log | awk -F '|' '{print $1}')
		
		max_streak=0
		for heist in $j; do
			h=$('$heist' +%s)
			c=0
			for heis in $j; do
				h1=$('$heis' +%s)
				if [ $((h1-h)) -lt 300 ]; then
					((c++))
				fi
			done

			if [ $max_streak -lt $c ] ; then
				max_streak=$c

			fi
		done
		streak=$((max_streak*25))

		clutch=0
		if [ "$user"="$clutcher" ] ;then
			clutch+=100
		fi
		last=$(sed -n "/$name/p" heist.log | tail -1 | awk -F '|' '{print $1}')
		now=$(date +%s)
		t=$('$last'+%s)
		time=$(now-t)
		decay=$(awk "BEGIN {print log($time+1)}")
		
		score=$(awk "BEGIN {print ($streak + $clutch - $decay)/$active}")

		echo "$name : $score : $t" >> leaderboard.txt
		
	done
	sort -t':' -k2,2nr -k3,3nr leaderboard.txt
	nl leaderboard.txt > tmp && mv tmp leaderboard.txt
	touch tmp
	for user in $(awk '{print $2}' leaderboard.txt); do
		
		old=$(grep -w "$user" preleaderboard.txt | awk '{print $1}' )
		new=$(grep -w "$user" leaderboard.txt | awk '{print $1}' )
		if [ -z "$old" ] ; then
 		   inc="NEW"
		else
 		   inc=$((new - old))
		fi
		str=$(grep -w "$user" leaderboard.txt | awk '{print "|" $1 "|" $2 "|"}')
		echo "$str $inc" >> tmp
	mv tmp leaderboard.txt
 
}


trendSetters(){
	score
	sed '1,3!d' leaderboard.txt | awk '{print $1 "|" $2 "|" $3 "|" $5}'

}
trendSetters