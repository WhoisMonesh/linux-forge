```bash
mkdir -p /opt/tomcat-grpc/conf
cat <<'EOF' > /opt/tomcat-grpc/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-grpc" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-grpc/conf/tomcat-users.xml
```
