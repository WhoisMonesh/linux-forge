# Fix Tomcat Wrong Shutdown Port (config)

Production incident on **`config`**: `/opt/tomcat-fix-config/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
