#!/bin/bash
secureVault(){

	mkdir -p /opt/Bashrot_vault
	chmod 700 /opt/Bashrot_vault
	
	setfacl -m g:guards:rwx /opt/Bashrot_vault
	setfacl -m g:wardens:rwx /opt/Bashrot_vault
	setfacl -m g:bashers:--- /opt/Bashrot_vault

	mkdir -p /opt/Bashrot_vault/.secret
	chmod 700 /opt/Bashrot_vault/.secret
	setfacl -m g:bashers:--x /opt/Bashrot_vault/.secret


}
secureVault