```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/bridge.yaml
#cloud-config
hostname: bridge-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
