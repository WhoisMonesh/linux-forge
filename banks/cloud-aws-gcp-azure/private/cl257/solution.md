```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/cobalt.yaml
#cloud-config
hostname: cobalt-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
