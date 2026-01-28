#!/bin/bash

# Script to collect BGP information for 10.11.1.0/24 prefix from routers along the path
# from f2-p1-t1-r1 to f1-c1-t3-r1

OUTPUT_FILE="bandwidth-propagation-actual.md"

echo "# BGP Link Bandwidth Extended Community Propagation - Actual Data" > $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "This file contains the actual BGP information for the 10.11.1.0/24 prefix collected from routers along the path from f2-p1-t1-r1 to f1-c1-t3-r1." >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "Data collected on: $(date)" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

# Function to query a router and append the output to our file
query_router() {
    local router=$1
    local description=$2
    
    echo "## $router - $description" >> $OUTPUT_FILE
    echo "" >> $OUTPUT_FILE
    echo '```' >> $OUTPUT_FILE
    docker exec $router vtysh -c 'show ip bgp 10.11.1.0/24' >> $OUTPUT_FILE
    echo '```' >> $OUTPUT_FILE
    echo "" >> $OUTPUT_FILE
}

# 1. Source router
echo "### Source Router" >> $OUTPUT_FILE
query_router "clab-clos-fabrics-f2-p1-t1-r1" "Fabric 2, POD1, T1 Router 1 (Source)"

# 2. First hop from source
echo "### Path Through Fabric 2" >> $OUTPUT_FILE
query_router "clab-clos-fabrics-f2-p1-t2-r1" "Fabric 2, POD1, T2 Router 1"
query_router "clab-clos-fabrics-f2-c1-t3-r1" "Fabric 2, Spine Router"
query_router "clab-clos-fabrics-f2-p3-t2-r1" "Fabric 2, POD3, T2 Router 1 (Interconnection POD)"
query_router "clab-clos-fabrics-f2-p3-t1-r1" "Fabric 2, POD3, T1 Router 1 (Interconnection POD)"

# 3. Path through Fabric 1
echo "### Path Through Fabric 1" >> $OUTPUT_FILE
query_router "clab-clos-fabrics-f1-p3-t1-r1" "Fabric 1, POD3, T1 Router 1 (Interconnection POD)"
query_router "clab-clos-fabrics-f1-p3-t2-r1" "Fabric 1, POD3, T2 Router 1 (Interconnection POD)"
query_router "clab-clos-fabrics-f1-c1-t3-r1" "Fabric 1, Spine Router (Destination)"

echo "Data collection complete. Results saved to $OUTPUT_FILE"