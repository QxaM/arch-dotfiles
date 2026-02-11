#! /bin/bash

cpuUsage=($(mpstat 1 1 |
  tail -1 |
  awk -F " " '{ print $3, $5, $6, $12, (100 - $12) }'))
cpuTemperature=($(sensors |
  awk '/Tctl/ || /Tdie/' |
  awk -F " " '{ while (match($0, /[0-9]+(\.[0-9]+)?/)) { print substr($0, RSTART, RLENGTH); $0 = substr($0, RSTART + RLENGTH) } }' |
  awk '{ print }' ORS=',' |
  awk -F "," '{ print $1, $2 }'))

usrUsage="${cpuUsage[0]}"
sysUsage="${cpuUsage[1]}"
ioWait="${cpuUsage[2]}"
idle="${cpuUsage[3]}"
cpuUsage="${cpuUsage[4]}"
tCtl="${cpuTemperature[0]}"
tDie="${cpuTemperature[1]}"

usageJson='{\n\t"userCpu" : %.2f,\n\t"systemCpu" : %.2f,\n\t"ioWait" : %.2f,\n\t"idle" : %.2f,\n\t"cpuUsage" : %.2f,\n\t"tCtl" : %.1f,\n\t"tDie" : %.1f\n}\n'

printf "$usageJson" "${usrUsage}" "${sysUsage}" "${ioWait}" "${idle}" "${cpuUsage}" "${tCtl}" "${tDie}"
