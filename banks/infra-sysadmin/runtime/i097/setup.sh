#!/usr/bin/env bash
sysctl -w net.ipv4.tcp_syncookies=0 >/dev/null
