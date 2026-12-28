```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/ember.yaml
#cloud-config
hostname: ember-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
