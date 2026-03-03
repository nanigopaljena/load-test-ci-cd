#!/usr/bin/env bash
set -e

TPS=${1:-10}
DURATION=${2:-60}

JMETER_CMD=${JMETER_CMD:-jmeter}

echo "Running test with TPS=$TPS for $DURATION seconds"

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
REPORT_DIR="report-$TIMESTAMP"
HTML_DIR="$REPORT_DIR/html"

# 🔥 FIX: Create directories BEFORE JMeter runs
mkdir -p "$HTML_DIR"

$JMETER_CMD -n \
-t jmeter/test-plan.jmx \
-Jtps=$TPS \
-Jduration=$DURATION \
-l $REPORT_DIR/results.jtl \
-e -o "$HTML_DIR"

echo "Report generated at $HTML_DIR"