```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/origin.yaml
#cloud-config
hostname: origin-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
