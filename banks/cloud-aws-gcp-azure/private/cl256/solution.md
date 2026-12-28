```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/cloud.yaml
#cloud-config
hostname: cloud-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
