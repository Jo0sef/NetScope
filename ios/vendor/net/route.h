/* Minimal Darwin routing structures for NetScope.
   The theos iOS SDK headers do not ship <net/route.h>, so the few definitions the
   ARP-table and default-gateway readers need are copied here from Apple's xnu
   (bsd/net/route.h). Layout must match the kernel exactly. */
#ifndef NETSCOPE_VENDOR_NET_ROUTE_H
#define NETSCOPE_VENDOR_NET_ROUTE_H

#include <stdint.h>
#include <sys/types.h>
#include <sys/socket.h>

struct rt_metrics {
    u_int32_t rmx_locks;
    u_int32_t rmx_mtu;
    u_int32_t rmx_hopcount;
    int32_t   rmx_expire;
    u_int32_t rmx_recvpipe;
    u_int32_t rmx_sendpipe;
    u_int32_t rmx_ssthresh;
    u_int32_t rmx_rtt;
    u_int32_t rmx_rttvar;
    u_int32_t rmx_pksent;
    u_int32_t rmx_filler[4];
};

struct rt_msghdr {
    u_short   rtm_msglen;
    u_char    rtm_version;
    u_char    rtm_type;
    u_short   rtm_index;
    int       rtm_flags;
    int       rtm_addrs;
    pid_t     rtm_pid;
    int       rtm_seq;
    int       rtm_errno;
    int       rtm_use;
    u_int32_t rtm_inits;
    struct rt_metrics rtm_rmx;
};

#define RTF_UP          0x1
#define RTF_GATEWAY     0x2
#define RTF_LLINFO      0x400

#define RTAX_DST        0
#define RTAX_GATEWAY    1
#define RTAX_NETMASK    2
#define RTAX_GENMASK    3
#define RTAX_IFP        4
#define RTAX_IFA        5
#define RTAX_AUTHOR     6
#define RTAX_BRD        7
#define RTAX_MAX        8

#define NET_RT_DUMP     1
#define NET_RT_FLAGS    2

#endif
