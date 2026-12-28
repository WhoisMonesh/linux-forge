```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/fiber.yaml
#cloud-config
hostname: fiber-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
