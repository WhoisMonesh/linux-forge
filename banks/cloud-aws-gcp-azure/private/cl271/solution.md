```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/glide.yaml
#cloud-config
hostname: glide-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
