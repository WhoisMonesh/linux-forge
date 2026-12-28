```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/drift.yaml
#cloud-config
hostname: drift-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
