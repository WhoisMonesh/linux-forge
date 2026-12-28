# Least-Privilege Nginx Restart Sudoer

User `deploy-bot` needs passwordless sudo **only** for `/usr/bin/systemctl restart nginx`. Create `/etc/sudoers.d/deploy-bot` with mode `0440`.
