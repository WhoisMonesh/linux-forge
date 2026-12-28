```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/apex.yaml
#cloud-config
hostname: apex-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
