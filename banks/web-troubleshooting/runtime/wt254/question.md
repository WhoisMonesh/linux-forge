# Fix Tomcat Invalid Connector Port (chat)

Tomcat for `chat` fails to bind because `/opt/tomcat-fix-chat/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
