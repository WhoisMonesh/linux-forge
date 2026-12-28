```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/beta.yaml
#cloud-config
hostname: beta-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
