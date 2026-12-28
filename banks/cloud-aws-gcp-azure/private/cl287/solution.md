```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/meadow.yaml
#cloud-config
hostname: meadow-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
