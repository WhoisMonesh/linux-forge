# Fix Tomcat Invalid Connector Port (downloads)

Tomcat for `downloads` fails to bind because `/opt/tomcat-fix-downloads/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
