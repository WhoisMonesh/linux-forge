```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/crown.yaml
#cloud-config
hostname: crown-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
