# Fix Tomcat Insufficient 64m Heap OOM (chat)

Production incident on **`chat`**: `/opt/tomcat-fix-chat/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
