#!/bin/bash
arch=$(uname -a)
pcpu=$(lscpu | grep "Socket(s):" | awk '{print $2}')
vcpu=$(nproc)
ramusage=$(free --mega | awk 'NR==2 {printf "%s/%sMB (%.2f%%)\n", $3,$2,$3*100/$2 }')
diskusage=$(df -BM | grep '^/dev/' | grep -v '/boot$' | awk '{u+=$3} END {print u}')
disktotal=$(df -BM | grep '^/dev/' | grep -v '/boot$' | awk '{t+=$2} END {printf "%.1f", t/1024}')
diskpercentage=$(df -BM | grep '^/dev/' | grep -v '/boot$' | awk '{u+=$3; t+=$2} END {printf "%d%%", u*100/t}')
cpuload=$(mpstat | grep all | awk '{printf("%.1f%%", 100-$NF)}')
lastboot=$(who -b | awk '{print $3 " " $4}')
lvm=$(lsblk  | grep lvm | wc -l)
checklvm=$(if [ $lvm -eq 0 ]; then echo "no"; else echo "yes"; fi)
checktcp=$(netstat -an | grep 'tcp' | grep -c 'ESTABLISHED')
userlogged=$(users | wc -w)
displayip=$(hostname -I)
displaymac=$(ip link show  | grep link/ether | awk '{print $2}')
sudos=$(journalctl | grep sudo | grep COMMAND | wc -l)

wall "    #Architecture: $arch
    #CPU physical: $pcpu
    #vCPU: $vcpu
    #Memory Usage: $ramusage
    #Disk usage: $diskusage/${disktotal}Gb ($diskpercentage)
    #CPU load: $cpuload
    #Last boot : $lastboot
    #LVM use: $checklvm
    #Connections TCP: $checktcp ESTABLISHED
    #User log: $userlogged
    #Network: IP $displayip ($displaymac)
    #Sudo: $sudos cmd"
