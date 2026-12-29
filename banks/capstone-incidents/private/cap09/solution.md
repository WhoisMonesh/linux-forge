```bash
sed -i 's|127.0.0.1:19999|127.0.0.1:8080|g' /etc/haproxy/haproxy.cfg
sed -i 's|SSLProtocol TLSv1 SSLv3|SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1|g' /etc/apache2/sites-available/edge-tls.conf
haproxy -c -f /etc/haproxy/haproxy.cfg && apachectl configtest
```

**Root cause & fix:** HAProxy forwarded to unreachable port `19999` and Apache exposed deprecated SSLv3/TLSv1 protocols.
