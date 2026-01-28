 # BGP Link Bandwidth Extended Community Propagation - Visual Representation

This document provides a visual representation of how the Link Bandwidth extended community is propagated and modified through the BGP confederation CLOS topology.

## Bandwidth Value Progression

```
                                                                 ┌───────────────────┐
                                                                 │                   │
                                                                 │  f1-c1-t3-r1      │
                                                                 │  (Spine Router)   │
                                                                 │                   │
                                                                 │  8.000 Mbps       │
                                                                 │  LB:65006:1000000 │
                                                                 └───────────────────┘
                                                                          ▲
                                                                          │
                                                                          │
                                                                          │
                                                                 ┌───────────────────┐
                                                                 │                   │
                                                                 │  f1-p3-t2-r1      │
                                                                 │  (T2 Router)      │
                                                                 │                   │
                                                                 │  4.000 Mbps       │
                                                                 │  LB:65105:500000  │
                                                                 └───────────────────┘
                                                                          ▲
                                                                          │
                                                                          │
                                                                          │
                                                                 ┌───────────────────┐
                                                                 │                   │
                                                                 │  f1-p3-t1-r1      │
                                                                 │  (T1 Router)      │
                                                                 │                   │
                                                                 │  4.000 Mbps       │
                                                                 │  LB:65105:500000  │
                                                                 └───────────────────┘
                                                                          ▲
                                                                          │
                                                                          │ Confederation Boundary
                                                                          │ (Fabric 2 → Fabric 1)
                                                                          │
┌───────────────────┐         ┌───────────────────┐         ┌───────────────────┐
│                   │         │                   │         │                   │
│  f2-c1-t3-r1      │         │  f2-p3-t2-r1      │         │  f2-p3-t1-r1      │
│  (Spine Router)   │ ──────> │  (T2 Router)      │ ──────> │  (T1 Router)      │
│                   │         │                   │         │                   │
│  1.000 Mbps       │         │  1.000 Mbps       │         │  2.000 Mbps       │
│  LB:65101:125000  │         │  LB:65101:125000  │         │  LB:65006:250000  │
└───────────────────┘         └───────────────────┘         └───────────────────┘
          ▲
          │
          │
          │
┌───────────────────┐
│                   │
│  f2-p1-t2-r1      │
│  (T2 Router)      │
│                   │
│  1.000 Mbps       │
│  LB:65101:125000  │
└───────────────────┘
          ▲
          │
          │
          │
┌───────────────────┐
│                   │
│  f2-p1-t1-r1      │
│  (Source Router)  │
│                   │
│  No LB shown      │
│                   │
└───────────────────┘
```

## Key Observations

1. **Bandwidth Doubling Pattern**:
   - 1.000 Mbps → 2.000 Mbps → 4.000 Mbps → 8.000 Mbps
   - The bandwidth value doubles at specific points in the path

2. **Modification Points**:
   - First modification: At f2-p3-t1-r1 (T1 router in Fabric 2's interconnection POD)
   - Second modification: When crossing confederation boundary to Fabric 1
   - Third modification: At f1-c1-t3-r1 (Spine router in Fabric 1)

3. **ASN Changes in Link Bandwidth Community**:
   - Original: LB:65101:125000 (T1 router's ASN)
   - Changed to: LB:65006:250000, then LB:65105:500000, then LB:65006:1000000

## Implications

This pattern suggests a deliberate traffic engineering policy where:

1. The bandwidth value is doubled at specific points in the network
2. The ASN in the Link Bandwidth community is updated to reflect the router that modified the value
3. The bandwidth information is preserved and enhanced across confederation boundaries

This behavior could be used to:
- Implement weighted load balancing
- Account for aggregated bandwidth of multiple paths
- Prioritize certain paths based on available bandwidth
- Optimize traffic flow across the confederation boundary