```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/falcon.yaml
#cloud-config
hostname: falcon-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
