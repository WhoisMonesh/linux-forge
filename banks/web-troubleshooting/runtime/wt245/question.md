# Fix Tomcat Wrong Shutdown Port (assets)

Production incident on **`assets`**: `/opt/tomcat-fix-assets/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
