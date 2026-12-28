#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-lattice.conf
UUID=bad-lattice /mnt/lattice ext4 invalid_opt 0 0
EOF
