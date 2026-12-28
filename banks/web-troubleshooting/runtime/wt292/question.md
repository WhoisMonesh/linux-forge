# Fix Tomcat Insufficient 64m Heap OOM (catalog)

Production incident on **`catalog`**: `/opt/tomcat-fix-catalog/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
