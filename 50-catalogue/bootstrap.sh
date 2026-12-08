#!/bin/bash

component=$1
dnf install -y ansible
ansible-pull -U https://github.com/Mohanreddy-CLD/Ecom-Terraform.git -e component=$1 main.yml