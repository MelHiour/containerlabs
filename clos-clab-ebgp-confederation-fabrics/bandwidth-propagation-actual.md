# BGP Link Bandwidth Extended Community Propagation - Actual Data

This file contains the actual BGP information for the 10.11.1.0/24 prefix collected from routers along the path from f2-p1-t1-r1 to f1-c1-t3-r1.

Data collected on: Thu Aug  7 19:47:00 UTC 2025

### Source Router
## clab-clos-fabrics-f2-p1-t1-r1 - Fabric 2, POD1, T1 Router 1 (Source)

```
BGP routing table entry for 10.11.1.0/24
Paths: (1 available, best #1, table default)
  Advertised to non peer-group peers:
  100.64.1.2 100.64.1.6
  Local
    0.0.0.0 from 0.0.0.0 (100.64.0.1)
      Origin IGP, metric 0, weight 32768, valid, sourced, local, best (First path received)
      Last update: Thu Aug  7 19:29:25 2025
```

### Path Through Fabric 2
## clab-clos-fabrics-f2-p1-t2-r1 - Fabric 2, POD1, T2 Router 1

```
BGP routing table entry for 10.11.1.0/24
Paths: (1 available, best #1, table default)
  Advertised to non peer-group peers:
  100.64.1.1 100.64.1.9 100.64.3.2 100.64.3.6
  (65101)
    100.64.1.1 from 100.64.1.1 (100.64.0.1)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, best (First path received)
      Extended Community: LB:65101:125000 (1.000 Mbps)
      Last update: Thu Aug  7 19:29:32 2025
```

## clab-clos-fabrics-f2-c1-t3-r1 - Fabric 2, Spine Router

```
BGP routing table entry for 10.11.1.0/24
Paths: (1 available, best #1, table default)
  Advertised to non peer-group peers:
  100.64.3.1 100.64.4.1 100.64.6.1 100.64.7.1
  (65002 65101)
    100.64.3.1 from 100.64.3.1 (100.64.0.5)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, best (First path received)
      Extended Community: LB:65101:125000 (1.000 Mbps)
      Last update: Thu Aug  7 19:29:46 2025
```

## clab-clos-fabrics-f2-p3-t2-r1 - Fabric 2, POD3, T2 Router 1 (Interconnection POD)

```
BGP routing table entry for 10.11.1.0/24
Paths: (2 available, best #1, table default)
  Advertised to non peer-group peers:
  100.64.5.1 100.64.5.9 100.64.6.2 100.64.6.6
  (65100 65002 65101)
    100.64.6.2 from 100.64.6.2 (100.64.0.9)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath, best (Router ID)
      Extended Community: LB:65101:125000 (1.000 Mbps)
      Last update: Thu Aug  7 19:29:45 2025
  (65100 65002 65101)
    100.64.6.6 from 100.64.6.6 (100.64.0.10)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath
      Extended Community: LB:65101:125000 (1.000 Mbps)
      Last update: Thu Aug  7 19:29:40 2025
```

## clab-clos-fabrics-f2-p3-t1-r1 - Fabric 2, POD3, T1 Router 1 (Interconnection POD)

```
BGP routing table entry for 10.11.1.0/24
Paths: (2 available, best #2, table default)
  Advertised to non peer-group peers:
  100.64.5.2 100.64.5.6 100.64.100.1
  (65006 65100 65002 65101)
    100.64.5.6 from 100.64.5.6 (100.64.0.14)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath
      Extended Community: LB:65006:250000 (2.000 Mbps)
      Last update: Thu Aug  7 19:30:53 2025
  (65006 65100 65002 65101)
    100.64.5.2 from 100.64.5.2 (100.64.0.13)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath, best (Router ID)
      Extended Community: LB:65006:250000 (2.000 Mbps)
      Last update: Thu Aug  7 19:29:48 2025
```

### Path Through Fabric 1
## clab-clos-fabrics-f1-p3-t1-r1 - Fabric 1, POD3, T1 Router 1 (Interconnection POD)

```
BGP routing table entry for 10.11.1.0/24
Paths: (1 available, best #1, table default)
  Advertised to non peer-group peers:
  100.64.5.2 100.64.5.6 100.64.100.2
  65001
    100.64.100.2 from 100.64.100.2 (100.64.0.15)
      Origin IGP, metric 4294967294, valid, external, best (First path received)
      Extended Community: LB:65105:500000 (4.000 Mbps)
      Last update: Thu Aug  7 19:30:54 2025
```

## clab-clos-fabrics-f1-p3-t2-r1 - Fabric 1, POD3, T2 Router 1 (Interconnection POD)

```
BGP routing table entry for 10.11.1.0/24
Paths: (2 available, best #2, table default)
  Advertised to non peer-group peers:
  100.64.5.1 100.64.5.9 100.64.6.2 100.64.6.6
  (65106) 65001
    100.64.5.9 from 100.64.5.9 (100.64.0.16)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath
      Extended Community: LB:65106:500000 (4.000 Mbps)
      Last update: Thu Aug  7 19:30:54 2025
  (65105) 65001
    100.64.5.1 from 100.64.5.1 (100.64.0.15)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath, best (Router ID)
      Extended Community: LB:65105:500000 (4.000 Mbps)
      Last update: Thu Aug  7 19:30:54 2025
```

## clab-clos-fabrics-f1-c1-t3-r1 - Fabric 1, Spine Router (Destination)

```
BGP routing table entry for 10.11.1.0/24
Paths: (2 available, best #1, table default)
  Advertised to non peer-group peers:
  100.64.3.1 100.64.4.1 100.64.6.1 100.64.7.1
  (65006 65105) 65001
    100.64.6.1 from 100.64.6.1 (100.64.0.13)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath, best (Router ID)
      Extended Community: LB:65006:1000000 (8.000 Mbps)
      Last update: Thu Aug  7 19:30:54 2025
  (65008 65107) 65001
    100.64.7.1 from 100.64.7.1 (100.64.0.19)
      Origin IGP, metric 4294967294, localpref 100, valid, confed-external, multipath
      Extended Community: LB:65008:1000000 (8.000 Mbps)
      Last update: Thu Aug  7 19:30:54 2025
```

