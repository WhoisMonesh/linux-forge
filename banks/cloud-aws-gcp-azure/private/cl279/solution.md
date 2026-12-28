```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/kernel.yaml
#cloud-config
hostname: kernel-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
