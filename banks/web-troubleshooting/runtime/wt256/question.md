# Fix Tomcat Wrong Shutdown Port (cms)

Production incident on **`cms`**: `/opt/tomcat-fix-cms/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
