#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-10.conf
# Persistent mount configuration (mount-10.conf | i030)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-00010 LEGACY_DRIFT_I030 xfs defaults,noatime 0 2
EOF
