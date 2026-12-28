```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/onyx.yaml
#cloud-config
hostname: onyx-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
