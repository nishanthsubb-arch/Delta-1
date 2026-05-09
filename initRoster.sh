#!/bin/bash
sudo groupadd bashers
sudo groupadd guards
sudo groupadd wardens
touch leaderboard.txt

create_user(){
	name=$1
	img=$2
	key=$3
	grp=$4

	id "$name" &>/dev/null || sudo useradd -m -d "/home/$grp/$name" -g "$grp" "$name"
	hom=$(eval echo "~$name")
	curl -Ls "$img" -o /tmp/avatar.jpg
	jp2a --width=40 /tmp/avatar.jpg > "$hom/.avatar.txt"

	
	mkdir -p "$hom/.ssh"
	echo "$key" >> "$hom/.ssh/.key"
	chmod 700 "$hom/.ssh"
	chmod 600 "$hom/.ssh/.key"
	chown -R "$name:$grp" "$hom/.ssh"

	if [ "$grp" == "bashers" ] ; then
		sudo passwd -l "$name" &>/dev/null
		echo "cat ~/.avatar.txt" >> "$hom/.bashrc"
		echo "alias dih='cat'" >> "$hom/.bashrc"
		echo "alias TTT='clear'" >> "$hom/.bashrc"
		echo "alias larp='ls'" >> "$hom/.bashrc"
		mkdir -p "$hom/Drop_Zone"
		setfacl -m g:guards:r-x "$hom"

	fi
}

initRoster(){
	
	for user in $(yq ".roster.bashers[].username" roster.yaml); do
		key=$(yq ".roster.bashers[]|select(.username==$user)|.public_key" roster.yaml| tr -d '"')
		img=$(yq ".roster.bashers[]|select(.username==$user)|.image_url" roster.yaml| tr -d '"')
		create_user "$user" "$img" "$key" "bashers"
		
		 
	done 

	for user in $(yq ".roster.guards[].username" roster.yaml); do
		key=$(yq ".roster.guards[]|select(.username==$user)|.public_key" roster.yaml| tr -d '"')
		img=$(yq ".roster.guards[]|select(.username==$user)|.image_url" roster.yaml| tr -d '"')
		create_user "$user" "$img" "$key" "guards"
		

	done 
	
	for user in $(yq ".roster.wardens[].username" roster.yaml); do
		key=$(yq ".roster.wardens[]|select(.username=="$user")|.public_key" roster.yaml| tr -d '"')		
		img=$(yq ".roster.wardens[]|select(.username=="$user")|.image_url" roster.yaml| tr -d '"')
		create_user "$user" "$img" "$key" "wardens"
		
	done
}

initRoster




which line here is printing the img

