```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/harbor.yaml
#cloud-config
hostname: harbor-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
