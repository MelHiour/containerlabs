#!/bin/bash

# Script to add or remove "bgp bestpath as-path confed" from all T2 routers in InterDC PODs
# This affects POD3 and POD4 T2 routers in both fabrics
# For use with running containerlab instances

# Check if action parameter is provided
if [ "$1" != "add" ] && [ "$1" != "remove" ]; then
  echo "Usage: $0 <add|remove>"
  echo "  add    - Add 'bgp bestpath as-path confed' to all T2 routers in InterDC PODs"
  echo "  remove - Remove 'bgp bestpath as-path confed' from all T2 routers in InterDC PODs"
  exit 1
fi

ACTION=$1
echo "Action: $ACTION 'bgp bestpath as-path confed' on InterDC POD T2 routers..."

# Define the T2 router containers in InterDC PODs
T2_ROUTERS=(
  "clab-clos-fabrics-f1-p3-t2-r1"
  "clab-clos-fabrics-f1-p3-t2-r2"
  "clab-clos-fabrics-f1-p4-t2-r1"
  "clab-clos-fabrics-f1-p4-t2-r2"
  "clab-clos-fabrics-f2-p3-t2-r1"
  "clab-clos-fabrics-f2-p3-t2-r2"
  "clab-clos-fabrics-f2-p4-t2-r1"
  "clab-clos-fabrics-f2-p4-t2-r2"
)

# Process each router
for router in "${T2_ROUTERS[@]}"; do
  echo "Processing $router"
  
  if [ "$ACTION" == "add" ]; then
    # Connect to the container and add the line using vtysh
    sudo docker exec -it $router vtysh -c "configure terminal" -c "router bgp" -c "bgp bestpath as-path confed" -c "write" -c "exit"
    # Clear BGP sessions to apply the change immediately
    sudo docker exec -it $router vtysh -c "clear ip bgp *"
    echo "✓ Added 'bgp bestpath as-path confed' to $router and cleared BGP sessions"
  else
    # Connect to the container and remove the line using vtysh
    sudo docker exec -it $router vtysh -c "configure terminal" -c "router bgp" -c "no bgp bestpath as-path confed" -c "write" -c "exit"
    # Clear BGP sessions to apply the change immediately
    sudo docker exec -it $router vtysh -c "clear ip bgp *"
    echo "✓ Removed 'bgp bestpath as-path confed' from $router and cleared BGP sessions"
  fi
done

echo "Done! All InterDC POD T2 routers have been updated."

# Verify the changes
echo ""
echo "Verifying configuration changes..."
for router in "${T2_ROUTERS[@]}"; do
  echo ""
  echo "Configuration for $router:"
  sudo docker exec -it $router vtysh -c "show running-config | include bgp bestpath"
done