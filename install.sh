#!/bin/bash 

set -e 

sudo apt update && sudo apt upgrade -y 

sudo apt install docker.io -y

git clone https://github.com/oracle-samples/db-sample-schemas.git

sudo docker run -d --name oracle-xe   \
-p 1521:1521   \
-e ORACLE_PASSWORD="1234"   \
-v ~/db-sample-schemas/human_resources:/opt/human_resources:ro   gvenzl/oracle-xe:21.3.0-slim

sudo docker exec -it oracle-xe sqlplus system/1234@//localhost:1521/XEPDB1

# inside sql 
ALTER USER hr IDENTIFIED BY hr1234 ACCOUNT UNLOCK;

sudo docker exec -it oracle-xe sqlplus hr/hr1234@//localhost:1521/XEPDB1



