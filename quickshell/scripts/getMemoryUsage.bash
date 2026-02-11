#! /bin/bash

kbToMb=1024
memoryUsages=($(free |
  grep "Mem:" |
  awk -F " " '{ print $2, $3, $7 }'))
swapUsages=($(free |
  grep "Swap:" |
  awk -F " " '{ print $2, $3, $4 }'))

totalMemory="${memoryUsages[0]}"
usedMemory="${memoryUsages[1]}"
freeMemory="${memoryUsages[2]}"
totalMemoryMb=$(awk -v totalMemory=$totalMemory -v kbToMb=$kbToMb 'BEGIN { print ( totalMemory / kbToMb ) }')
usedMemoryMb=$(awk -v usedMemory=$usedMemory -v kbToMb=$kbToMb 'BEGIN { print ( usedMemory / kbToMb ) }')
freeMemoryMb=$(awk -v freeMemory=$freeMemory -v kbToMb=$kbToMb 'BEGIN { print ( freeMemory / kbToMb ) }')

totalSwap="${swapUsages[0]}"
usedSwap="${swapUsages[1]}"
freeSwap="${swapUsages[2]}"
totalSwapMb=$(awk -v totalSwap=$totalSwap -v kbToMb=$kbToMb 'BEGIN { print ( totalSwap / kbToMb ) }')
usedSwapMb=$(awk -v usedSwap=$usedSwap -v kbToMb=$kbToMb 'BEGIN { print ( usedSwap / kbToMb ) }')
freeSwapMb=$(awk -v freeSwap=$freeSwap -v kbToMb=$kbToMb 'BEGIN { print ( freeSwap / kbToMb ) }')

usageJson='{\n\t"totalMemory" : %.1f,\n\t"usedMemory" : %.1f,\n\t"freeMemory" : %.1f,\n\t"totalSwap" : %.1f,\n\t"usedSwap" : %.1f,\n\t"freeSwap" : %.1f\n}\n'

printf "$usageJson" "${totalMemoryMb}" "${usedMemoryMb}" "${freeMemoryMb}" "${totalSwapMb}" "${usedSwapMb}" "${freeSwapMb}"
