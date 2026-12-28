```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/meteor.yaml
#cloud-config
hostname: meteor-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
