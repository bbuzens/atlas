#!/bin/sh
# Dimensionne la JVM selon la mémoire libre avant de lancer JMeter.
# Adapté d'un script publié par BlazeMeter.
set -eu

free_mem=$(awk '/MemFree/ { print int($2/1024) }' /proc/meminfo)
heap=$((free_mem / 10 * 8))
young=$((free_mem / 10 * 2))
export JVM_ARGS="-Xmn${young}m -Xms${heap}m -Xmx${heap}m"

echo "Début JMeter : $(date) ; JVM_ARGS=${JVM_ARGS}"
rm -rf results/rapport
jmeter "$@"
echo "Fin JMeter : $(date)"
