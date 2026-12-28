# Fix Sysctl Forwarding Regression (chat)

Container/VPN routing broke on `chat` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-chat.conf`. Update it to **`ip_forward=1`**.
