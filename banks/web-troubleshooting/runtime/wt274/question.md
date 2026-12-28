# Fix Tomcat Wrong Shutdown Port (gateway)

Production incident on **`gateway`**: `/opt/tomcat-fix-gateway/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
