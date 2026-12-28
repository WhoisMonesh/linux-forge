```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/nova.yaml
#cloud-config
hostname: nova-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
