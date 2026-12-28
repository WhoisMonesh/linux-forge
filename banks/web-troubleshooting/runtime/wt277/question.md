# Fix Tomcat Wrong Shutdown Port (grpc)

Production incident on **`grpc`**: `/opt/tomcat-fix-grpc/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
