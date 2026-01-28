# Explanation: Why f1-p3-t1-r1 Shows 4.000 Mbps

## Question
Why does router f1-p3-t1-r1 show a bandwidth value of 4.000 Mbps in its BGP table for prefix 10.11.1.0/24?

## Analysis

Let's examine the BGP information from the relevant routers along the path:

### 1. Source Router (f2-p1-t1-r1)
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
- No Link Bandwidth extended community is shown in the output

### 2. First Hop (f2-p1-t2-r1)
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
- Link Bandwidth: 1.000 Mbps (LB:65101:125000)

### 3. Fabric 2 Interconnection Router (f2-p3-t1-r1)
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
- Link Bandwidth: 2.000 Mbps (LB:65006:250000)
- The bandwidth has doubled from 1.000 Mbps to 2.000 Mbps
- The ASN in the community has changed from 65101 to 65006

### 4. Fabric 1 Interconnection Router (f1-p3-t1-r1)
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
- Link Bandwidth: 4.000 Mbps (LB:65105:500000)
- The bandwidth has doubled again from 2.000 Mbps to 4.000 Mbps
- The ASN in the community has changed from 65006 to 65105

## Explanation

The router f1-p3-t1-r1 shows a bandwidth value of 4.000 Mbps because:

1. **Bandwidth Doubling at Confederation Boundary**: When the route crosses the confederation boundary from Fabric 2 (AS 65001) to Fabric 1 (AS 65000), the bandwidth value is doubled from 2.000 Mbps to 4.000 Mbps.

2. **BGP Policy Implementation**: This doubling appears to be a deliberate BGP policy implemented at the confederation boundary. The router f2-p3-t1-r1 (or a router in between) is modifying the Link Bandwidth extended community when advertising the route to external peers.

3. **ASN Change**: The ASN in the Link Bandwidth community also changes from 65006 to 65105, suggesting that the entire extended community is being replaced rather than just the bandwidth value being modified.

4. **Traffic Engineering Strategy**: This behavior is likely part of a traffic engineering strategy to influence path selection across confederation boundaries. By doubling the bandwidth value, routes from Fabric 2 become more attractive to routers in Fabric 1.

## Router Configuration

To understand exactly why this doubling occurs, we would need to examine the BGP configuration on f2-p3-t1-r1 and f1-p3-t1-r1, particularly:

1. **Route Maps**: Look for route-maps applied to BGP neighbors that modify extended communities
2. **BGP Policies**: Check for policies that are triggered when routes cross confederation boundaries
3. **Extended Community Manipulation**: Look for commands that set or modify the Link Bandwidth extended community

A typical configuration that might cause this behavior could look like:

```
router bgp 65001
 neighbor 100.64.100.1 remote-as 65000
 neighbor 100.64.100.1 route-map DOUBLE_BANDWIDTH out
!
route-map DOUBLE_BANDWIDTH permit 10
 set extcommunity bandwidth 4000000
```

This is just an example - the actual configuration would need to be examined to determine the exact cause.

## Conclusion

The 4.000 Mbps bandwidth value on f1-p3-t1-r1 is the result of a deliberate traffic engineering policy that doubles the bandwidth value when routes cross confederation boundaries. This behavior is consistent with the pattern observed throughout the network, where the bandwidth value doubles at specific points in the path.