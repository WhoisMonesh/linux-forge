```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/edge.yaml
#cloud-config
hostname: edge-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
