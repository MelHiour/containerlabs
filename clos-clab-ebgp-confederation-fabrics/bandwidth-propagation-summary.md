# BGP Link Bandwidth Extended Community Propagation - Summary

## Overview

This document summarizes the findings from the actual BGP data collected from routers along the path from f2-p1-t1-r1 to f1-c1-t3-r1 for the prefix 10.11.1.0/24.

## Key Findings

### 1. Bandwidth Value Changes

The most significant observation is that the Link Bandwidth extended community value **increases** as the route propagates through the network:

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

This suggests that routers are modifying the Link Bandwidth extended community as the route propagates, possibly to:
- Account for the available bandwidth on each link
- Implement traffic engineering policies
- Reflect the aggregated bandwidth of multiple paths

### 2. AS Path Handling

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

### 3. ASN in Link Bandwidth Community

The ASN in the Link Bandwidth community also changes:

| Router | LB Community | ASN |
|--------|-------------|-----|
| f2-p1-t2-r1 | LB:65101:125000 | 65101 (T1 router's ASN) |
| f2-p3-t1-r1 | LB:65006:250000 | 65006 (Different ASN) |
| f1-p3-t1-r1 | LB:65105:500000 | 65105 (Different ASN) |
| f1-c1-t3-r1 | LB:65006:1000000 | 65006 (Different ASN) |

This suggests that routers are not just updating the bandwidth value but also the ASN in the community, possibly to reflect the ASN of the router that last modified the bandwidth value.

### 4. Multiple Paths

Several routers show multiple paths for the same prefix:

- f2-p3-t2-r1: 2 paths available
- f2-p3-t1-r1: 2 paths available
- f1-p3-t2-r1: 2 paths available
- f1-c1-t3-r1: 2 paths available

This indicates that the network is using multipath routing, which can provide load balancing and redundancy.

## Conclusion

The Link Bandwidth extended community is not only preserved across the BGP confederation boundaries but is actively modified by routers along the path. The bandwidth value increases at specific points in the network, suggesting a deliberate traffic engineering policy.

This behavior differs from the theoretical expectation that the Link Bandwidth extended community would be preserved unchanged. Instead, we see that routers are using this attribute dynamically to influence routing decisions and potentially optimize traffic flow.

The ASN in the Link Bandwidth community also changes, which could be used to track which router last modified the bandwidth value or to implement specific routing policies based on the originating ASN.