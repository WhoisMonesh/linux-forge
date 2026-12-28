```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/omega.yaml
#cloud-config
hostname: omega-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
