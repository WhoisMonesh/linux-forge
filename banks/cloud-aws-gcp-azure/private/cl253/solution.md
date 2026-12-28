```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/carbon.yaml
#cloud-config
hostname: carbon-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
