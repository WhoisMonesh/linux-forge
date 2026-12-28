```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/node.yaml
#cloud-config
hostname: node-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
