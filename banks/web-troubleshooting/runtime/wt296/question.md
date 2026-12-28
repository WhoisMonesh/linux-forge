# Fix Tomcat Insufficient 64m Heap OOM (cms)

Production incident on **`cms`**: `/opt/tomcat-fix-cms/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
