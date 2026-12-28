# Fix Tomcat Wrong Shutdown Port (blog)

Production incident on **`blog`**: `/opt/tomcat-fix-blog/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
