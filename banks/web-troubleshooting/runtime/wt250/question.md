# Fix Tomcat Invalid Connector Port (booking)

Tomcat for `booking` fails to bind because `/opt/tomcat-fix-booking/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
