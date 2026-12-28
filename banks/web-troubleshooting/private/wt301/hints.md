Inspect `/opt/tomcat-fix-docs/bin/setenv.sh` to find `-Xmx64m`.

---

Replace it with `CATALINA_OPTS="-Xmx1024m"`.
