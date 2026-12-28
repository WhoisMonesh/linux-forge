Inspect `/opt/tomcat-fix-erp/bin/setenv.sh` to find `-Xmx64m`.

---

Replace it with `CATALINA_OPTS="-Xmx1024m"`.
