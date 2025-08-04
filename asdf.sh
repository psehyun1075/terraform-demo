#!/bin/bash

terraform apply -auto-approve
curl $(terraform output -raw public_ip):8888
if [ $? == 0 ]
  echo "success"
else