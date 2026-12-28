# Fix Tomcat Wrong Shutdown Port (hr)

Production incident on **`hr`**: `/opt/tomcat-fix-hr/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
