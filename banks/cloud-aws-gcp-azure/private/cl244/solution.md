```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/delta.yaml
#cloud-config
hostname: delta-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
