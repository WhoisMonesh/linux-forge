```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/cedar.yaml
#cloud-config
hostname: cedar-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
