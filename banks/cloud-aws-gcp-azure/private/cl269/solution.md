```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/frost.yaml
#cloud-config
hostname: frost-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
