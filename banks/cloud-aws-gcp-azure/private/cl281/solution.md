```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/lantern.yaml
#cloud-config
hostname: lantern-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
