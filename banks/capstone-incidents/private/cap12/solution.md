```bash
sed -i 's|192.0.2.99|10.20.30.40|g' /etc/bind/zones/db.corp.internal
sed -i 's|recursion no;|recursion yes;|g' /etc/bind/named.conf.options
cat /etc/bind/zones/db.corp.internal
```

**Root cause & fix:** A stale TEST-NET A record caused resolution failures and disabled recursion blocked internal forwarding.
