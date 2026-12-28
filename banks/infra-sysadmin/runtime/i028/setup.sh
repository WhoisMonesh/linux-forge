#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-08.conf
# Persistent mount configuration (mount-08.conf | i028)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0008 LEGACY_DRIFT_I028 xfs defaults,noatime 0 2
EOF
