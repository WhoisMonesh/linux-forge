```bash
sed -i 's|-Xmx128m|-Xmx2048m|g' /opt/tomcat/bin/setenv.sh
chmod +x /opt/tomcat/bin/setenv.sh
sed -i 's|port="19999"|port="8080"|g' /opt/tomcat/conf/server.xml
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/tomcat-app.service
catalina.sh configtest
```

**Root cause & fix:** Undersized `-Xmx128m` triggered immediate OOM crashes, the Connector bound wrong port `19999`, and `Restart=no` prevented systemd auto-recovery.
