# Fix Tomcat Wrong Shutdown Port (docs)

Production incident on **`docs`**: `/opt/tomcat-fix-docs/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
