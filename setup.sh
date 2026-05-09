#!/bin/bash
chmod +x initRoster.sh
chmod +x secureVault.sh
chmod +x generateLore.sh
chmod +x collectTax.sh
chmod +x verifyHeist.sh
chmod +x trendSetters.sh
chmod +x wipeTimeline.sh
./initRoster.sh
./secureVault.sh
sudo ./generateLore.sh &
(crontab -l 2>/dev/null; echo "*/5 * * * * collectTax.sh") | crontab -
chmod 700 trendSetters.sh
setfacl -m g:wardens:--x trendSetters.sh
chmod 700 verifyHeist.sh
setfacl -m g:wardens:--x verifyHeist.sh
