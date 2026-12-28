# Fix Tomcat Insufficient 64m Heap OOM (data)

Production incident on **`data`**: `/opt/tomcat-fix-data/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
