# Fix Tomcat Insufficient 64m Heap OOM (erp)

Production incident on **`erp`**: `/opt/tomcat-fix-erp/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
