# Fix Tomcat Wrong Shutdown Port (downloads)

Production incident on **`downloads`**: `/opt/tomcat-fix-downloads/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
