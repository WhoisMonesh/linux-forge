```bash
mkdir -p /opt/tomcat-catalog/conf
cat <<'EOF' > /opt/tomcat-catalog/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-catalog" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-catalog/conf/tomcat-users.xml
```
