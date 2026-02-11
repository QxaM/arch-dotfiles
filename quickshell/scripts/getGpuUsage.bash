#! /bin/bash

read-dom() {
  local IFS=\>
  read -d \< ENTITY CONTENT
}

gpuUsageXml=$(nvidia-smi -q -x)

gpuUsage=$(echo $gpuUsageXml | xmllint - --xpath 'string(//utilization/gpu_util)')
gpuRamUsage=$(echo $gpuUsageXml | xmllint - --xpath 'string(//utilization/memory_util)')
gpuTemp=$(echo $gpuUsageXml | xmllint - --xpath 'string(//temperature/gpu_temp)')
gpuPower=$(echo $gpuUsageXml | xmllint - --xpath 'string(//gpu_power_readings/instant_power_draw)')
gpuFanSpeed=$(echo $gpuUsageXml | xmllint - --xpath 'string(//fan_speed)')

usageJson='{\n\t"gpuUsage" : %.1f,\n\t"gpuRamUsage" : %.1f,\n\t"gpuTemperature" : %.1f,\n\t"gpuPower" : %.1f,\n\t"gpuFanSpeed" : %.1f\n}\n'

printf "$usageJson" "${gpuUsage}" "${gpuRamUsage}" "${gpuTemp}" "${gpuPower}" "${gpuFanSpeed}"
