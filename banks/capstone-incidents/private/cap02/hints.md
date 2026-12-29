**Where to look:** Inspect `/opt/tomcat/bin/setenv.sh`, `/opt/tomcat/conf/server.xml`, and `/etc/systemd/system/tomcat-app.service`.

---

**How to inspect:** Run `grep -n Xmx /opt/tomcat/bin/setenv.sh`, `grep -n Connector /opt/tomcat/conf/server.xml`, and `grep -n Restart /etc/systemd/system/tomcat-app.service`.

---

**Fix strategy:** Patch `-Xmx128m` → `-Xmx2048m` (`chmod +x`), Connector `19999` → `8080`, and `Restart=no` → `Restart=always`.
