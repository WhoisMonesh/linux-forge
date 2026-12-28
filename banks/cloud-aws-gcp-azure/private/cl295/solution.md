```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/oasis.yaml
#cloud-config
hostname: oasis-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
