```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/cipher.yaml
#cloud-config
hostname: cipher-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
