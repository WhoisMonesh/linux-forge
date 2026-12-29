#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-02.conf
# Persistent mount configuration (mount-02.conf | i022)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0002 old_mount_opt xfs defaults,noatime 0 2
EOF
