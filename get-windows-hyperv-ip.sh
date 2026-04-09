# get hyperv ip
# set it as env variable for future scripts
# set /etc/resolv.conf with new nameserver.
# always only have 1 172 address to avoid bloat and security concerns

#!/bin/bash

hypervip=$(ip route | grep default | awk '{print $3}')
FILE="$HOME/.zshrc"

echo $hypervip
export HYPERVIP=$hypervip

if grep -q "^HYPERVIP=" "$FILE" ; then
    sed -i "s/^HYPERVIP=.*/HYPERVIP=$hypervip/" "$FILE"
else
    echo HYPERVIP=$hypervip >> "$FILE"
fi