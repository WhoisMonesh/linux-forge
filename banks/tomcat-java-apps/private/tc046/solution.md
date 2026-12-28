```bash
grep -n 'port="19999"' /opt/tomcat-kiosk/conf/server.xml
sed -i 's|port="19999"|port="8445"|g' /opt/tomcat-kiosk/conf/server.xml
grep -n 'Connector' /opt/tomcat-kiosk/conf/server.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-kiosk/conf/server.xml` contained a drifted/misconfigured value (`port="19999"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
