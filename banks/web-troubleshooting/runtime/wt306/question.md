# Fix Tomcat Insufficient 64m Heap OOM (export)

Production incident on **`export`**: `/opt/tomcat-fix-export/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
