```bash
mkdir -p /opt/tomcat-fraud/conf
cat <<'EOF' > /opt/tomcat-fraud/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-fraud" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-fraud/conf/tomcat-users.xml
```
