# BGP Confederation CLOS Fabrics Lab

This lab demonstrates two interconnected CLOS fabrics using BGP confederations. Each fabric uses its own BGP confederation identifier, but they share the same internal AS numbers. The fabrics are connected through the POD3 T1 routers.

## Topology Overview

The lab consists of two identical CLOS fabrics (fabric1 and fabric2), each with:

- 4 Tier 3 (Spine) switches
- 8 Tier 2 (Aggregation) switches (2 per POD)
- 8 Tier 1 (Leaf) switches (2 per POD)

The fabrics are interconnected through the POD3 and POD4 T1 routers:
- f1-p3-t1-r1 connects to f2-p3-t1-r1
- f1-p3-t1-r2 connects to f2-p3-t1-r2
- f1-p4-t1-r1 connects to f2-p4-t1-r1
- f1-p4-t1-r2 connects to f2-p4-t1-r2

## BGP Configuration

### Fabric 1
- Confederation Identifier: 65000
- Advertised Prefix: 10.10.0.0/16

### Fabric 2
- Confederation Identifier: 65001
- Advertised Prefix: 10.11.0.0/16

### Internal AS Numbers (same in both fabrics)
- Tier 3 (Spine) switches: AS 65100
- POD1 Tier 2 (Aggregation) switches: AS 65002
- POD2 Tier 2 (Aggregation) switches: AS 65004
- POD3 Tier 2 (Aggregation) switches: AS 65006
- POD4 Tier 2 (Aggregation) switches: AS 65008
- POD1 Tier 1 (Leaf) switches: AS 65101, AS 65102
- POD2 Tier 1 (Leaf) switches: AS 65103, AS 65104
- POD3 Tier 1 (Leaf) switches: AS 65105, AS 65106
- POD4 Tier 1 (Leaf) switches: AS 65107, AS 65108

### Inter-Fabric Peering
- f1-p3-t1-r1 (AS 65000) peers with f2-p3-t1-r1 (AS 65001)
- f1-p3-t1-r2 (AS 65000) peers with f2-p3-t1-r2 (AS 65001)
- f1-p4-t1-r1 (AS 65000) peers with f2-p4-t1-r1 (AS 65001)
- f1-p4-t1-r2 (AS 65000) peers with f2-p4-t1-r2 (AS 65001)

## IP Addressing

The IP addressing scheme follows the same pattern in both fabrics:

- Loopback addresses: 100.64.0.x/32
- Links between T1 and T2 in POD1: 100.64.1.x/30
- Links between T1 and T2 in POD2: 100.64.2.x/30
- Links between T1 and T2 in POD3: 100.64.5.x/30
- Links between T1 and T2 in POD4: 100.64.7.x/30
- Links between T2 in POD1 and T3: 100.64.3.x/30
- Links between T2 in POD2 and T3: 100.64.4.x/30
- Links between T2 in POD3 and T3: 100.64.6.x/30
- Links between T2 in POD4 and T3: 100.64.8.x/30
- Links between fabrics: 100.64.100.x/30

## Features Demonstrated

1. **BGP Confederations**: Each fabric uses BGP confederations to reduce the number of iBGP sessions.
2. **Inter-Confederation BGP**: The two fabrics are connected using eBGP between their confederation identifiers.
3. **Next-hop-self**: All BGP neighbors are configured with next-hop-self to ensure proper routing.
4. **Route Advertisement**: Each fabric advertises a different prefix (10.10.0.0/16 and 10.11.0.0/16).
5. **BGP Max-Med Administrative**: All routers are configured with `bgp max-med administrative` to indicate they should not be used for transit traffic unless necessary.
6. **BGP Bestpath AS-Path Confed**: T2 routers in POD3 and POD4 are configured with `bgp bestpath as-path confed` to ensure proper path selection for inter-fabric traffic. Without this command, T2 routers would spray traffic among all T1s and Spine routers for inter-DC prefixes, as AS_CONFED_SEQUENCE is not counted towards AS_PATH length by default.

## Running the Lab

To start the lab:

```bash
sudo clab deploy -t clos.clab.yml
```

To verify the BGP sessions:

```bash
sudo clab exec --all -- vtysh -c "show ip bgp summary"
```

To verify the route advertisements:

```bash
sudo clab exec --all -- vtysh -c "show ip bgp"
```

To stop the lab:

```bash
sudo clab destroy -t clos.clab.yml