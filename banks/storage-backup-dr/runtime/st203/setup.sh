#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cart.conf
# Production configuration: cart.conf (samba-share-block-cart-smb | st203)
# Track: storage-backup-dr | Environment: production
[cart]
  LEGACY_DRIFT_ST203
  read only = no
  valid users = @cart
# End of managed configuration (st203)
EOF
