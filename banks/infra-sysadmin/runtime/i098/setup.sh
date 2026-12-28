#!/usr/bin/env bash
sysctl -w net.ipv4.conf.all.rp_filter=0 >/dev/null
