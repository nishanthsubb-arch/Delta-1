#!/bin/bash
wipeTimeline() {
  pkill -f generateLore
  rm -rf /home/bashers/*/*
  rm -rf /opt/Bashrot_vault
  setfacl -b /opt/Bashrot_vault
}
wipeTimeline