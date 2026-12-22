#!/usr/bin/env bash
set -euo pipefail

# OpenSlinky Linux Injector Helper
# Usage: ./slinky-linux.sh [srg|official] [/path/to/slinky.jar]

MODE="${1:-srg}"
JAR_PATH="${2:-$(pwd)/slinky-${MODE}.jar}"

if [[ ! -f "$JAR_PATH" ]]; then
  echo "Error: Payload JAR not found at $JAR_PATH"
  exit 1
fi

MC_PID=$(pgrep -f "net\.minecraft\.launchwrapper\.Launch|net\.minecraft\.client\.main\.Main" | head -n 1 || true)
if [[ -z "$MC_PID" ]]; then
  echo "Error: No running Minecraft 1.8.9 process found."
  exit 1
fi

echo "Found Minecraft 1.8.9 PID: $MC_PID (mode=$MODE, jar=$JAR_PATH)"
echo "Attach with jattach or JVMTI agent and invoke:"
echo "  dev.slinky.inject.Bootstrap.start(\"$MODE\", \"$JAR_PATH\")"
