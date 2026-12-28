```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/mercury.yaml
#cloud-config
hostname: mercury-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
