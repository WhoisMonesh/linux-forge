# Fix Tomcat Insufficient 64m Heap OOM (docs)

Production incident on **`docs`**: `/opt/tomcat-fix-docs/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
