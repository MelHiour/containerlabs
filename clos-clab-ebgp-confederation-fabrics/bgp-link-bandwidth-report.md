# BGP Link Bandwidth Extended Community Propagation in BGP Confederation CLOS Topology

## Executive Summary

This report analyzes how the BGP Link Bandwidth extended community is propagated through a BGP confederation CLOS topology. Based on actual data collected from routers, we discovered that the Link Bandwidth extended community is not only preserved across confederation boundaries but is actively modified by routers along the path. The bandwidth value follows a doubling pattern (1.000 Mbps → 2.000 Mbps → 4.000 Mbps → 8.000 Mbps) as it traverses the network, suggesting a deliberate traffic engineering policy.

## Background

The Link Bandwidth extended community is defined in [draft-ietf-idr-link-bandwidth](https://datatracker.ietf.org/doc/html/draft-ietf-idr-link-bandwidth) and is used to carry bandwidth information in BGP updates. In our lab environment, this community is being advertised from router f2-p1-t1-r1 for the prefix 10.11.1.0/24.

The lab consists of two BGP confederation fabrics:
- Fabric 1: Confederation AS 65000
- Fabric 2: Confederation AS 65001

Each fabric has multiple PODs, with POD3 and POD4 serving as interconnection PODs between the fabrics.

## Data Collection Methodology

We collected BGP information for the 10.11.1.0/24 prefix from routers along the path from f2-p1-t1-r1 (source) to f1-c1-t3-r1 (destination) using the following command:

```
show ip bgp 10.11.1.0/24
```

## Key Findings

### 1. Bandwidth Value Progression

The Link Bandwidth extended community value increases as the route propagates through the network:

| Router | Bandwidth Value | Format |
|--------|----------------|--------|
| f2-p1-t1-r1 (Source) | Not shown in output | N/A |
| f2-p1-t2-r1 | 1.000 Mbps | LB:65101:125000 |
| f2-c1-t3-r1 | 1.000 Mbps | LB:65101:125000 |
| f2-p3-t2-r1 | 1.000 Mbps | LB:65101:125000 |
| f2-p3-t1-r1 | 2.000 Mbps | LB:65006:250000 |
| f1-p3-t1-r1 | 4.000 Mbps | LB:65105:500000 |
| f1-p3-t2-r1 | 4.000 Mbps | LB:65105:500000 |
| f1-c1-t3-r1 | 8.000 Mbps | LB:65006:1000000 |

### 2. Modification Points

The bandwidth value is modified at three specific points in the network:

1. **First modification**: At f2-p3-t1-r1 (T1 router in Fabric 2's interconnection POD)
   - 1.000 Mbps → 2.000 Mbps
   - LB:65101:125000 → LB:65006:250000

2. **Second modification**: When crossing confederation boundary to Fabric 1
   - 2.000 Mbps → 4.000 Mbps
   - LB:65006:250000 → LB:65105:500000

3. **Third modification**: At f1-c1-t3-r1 (Spine router in Fabric 1)
   - 4.000 Mbps → 8.000 Mbps
   - LB:65105:500000 → LB:65006:1000000

### 3. AS Path Handling

The AS path information changes as expected through the confederation:

| Router | AS Path | Path Type |
|--------|---------|-----------|
| f2-p1-t1-r1 (Source) | Local | N/A |
| f2-p1-t2-r1 | (65101) | confed-external |
| f2-c1-t3-r1 | (65002 65101) | confed-external |
| f2-p3-t2-r1 | (65100 65002 65101) | confed-external |
| f2-p3-t1-r1 | (65006 65100 65002 65101) | confed-external |
| f1-p3-t1-r1 | 65001 | external |
| f1-p3-t2-r1 | (65105) 65001 | confed-external |
| f1-c1-t3-r1 | (65006 65105) 65001 | confed-external |

Key observations:
- Within each confederation, sub-AS paths are enclosed in parentheses
- When crossing confederation boundaries (f2-p3-t1-r1 to f1-p3-t1-r1), only the confederation AS (65001) is visible
- The path type changes from confed-external to external when crossing confederation boundaries

### 4. ASN in Link Bandwidth Community

The ASN in the Link Bandwidth community also changes:

| Router | LB Community | ASN |
|--------|-------------|-----|
| f2-p1-t2-r1 | LB:65101:125000 | 65101 (T1 router's ASN) |
| f2-p3-t1-r1 | LB:65006:250000 | 65006 (Different ASN) |
| f1-p3-t1-r1 | LB:65105:500000 | 65105 (Different ASN) |
| f1-c1-t3-r1 | LB:65006:1000000 | 65006 (Different ASN) |

### 5. Multiple Paths

Several routers show multiple paths for the same prefix:

- f2-p3-t2-r1: 2 paths available
- f2-p3-t1-r1: 2 paths available
- f1-p3-t2-r1: 2 paths available
- f1-c1-t3-r1: 2 paths available

This indicates that the network is using multipath routing, which can provide load balancing and redundancy.

## Visual Representation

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

## Implications and Applications

The observed behavior of the Link Bandwidth extended community suggests several potential applications:

1. **Weighted Load Balancing**: The increasing bandwidth values could be used to implement weighted load balancing, where paths with higher bandwidth values are preferred.

2. **Traffic Engineering**: By modifying the bandwidth value at specific points in the network, operators can influence traffic flow and optimize resource utilization.

3. **Path Selection**: The bandwidth information can be used as a tie-breaker in BGP path selection when multiple paths are available.

4. **Capacity Planning**: The bandwidth values could reflect the actual available bandwidth on each link, helping with capacity planning and traffic management.

5. **Inter-Domain Traffic Engineering**: The preservation and enhancement of bandwidth information across confederation boundaries enable traffic engineering across different administrative domains.

## Conclusion

The Link Bandwidth extended community is not only preserved across BGP confederation boundaries but is actively modified by routers along the path. The bandwidth value follows a doubling pattern as it traverses the network, suggesting a deliberate traffic engineering policy.

This behavior differs from the theoretical expectation that the Link Bandwidth extended community would be preserved unchanged. Instead, we see that routers are using this attribute dynamically to influence routing decisions and potentially optimize traffic flow.

The ASN in the Link Bandwidth community also changes, which could be used to track which router last modified the bandwidth value or to implement specific routing policies based on the originating ASN.

These findings demonstrate the flexibility and power of BGP extended communities in implementing sophisticated traffic engineering policies in complex network topologies.

## References

1. [draft-ietf-idr-link-bandwidth](https://datatracker.ietf.org/doc/html/draft-ietf-idr-link-bandwidth)
2. [FRR BGP Documentation](https://docs.frrouting.org/en/latest/bgp.html#configuration-guide)