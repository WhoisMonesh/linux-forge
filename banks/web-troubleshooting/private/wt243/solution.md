```bash
grep -n 'port="0"' /opt/tomcat-fix-analytics/conf/server.xml
sed -i 's|port="0"|port="8080"|g' /opt/tomcat-fix-analytics/conf/server.xml
cat /opt/tomcat-fix-analytics/conf/server.xml
```

**Root cause & fix:** Replacing `port="0"` with `port="8080"` restores valid configuration (`Connector port="8080"`) without duplicating keys or corrupting the file.
