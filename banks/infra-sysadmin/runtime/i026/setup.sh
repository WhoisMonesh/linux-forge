#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-06.conf
# Persistent mount configuration (mount-06.conf | i026)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0006 LEGACY_DRIFT_I026 xfs defaults,noatime 0 2
EOF
