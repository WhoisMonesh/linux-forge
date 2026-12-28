```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/lunar.yaml
#cloud-config
hostname: lunar-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
