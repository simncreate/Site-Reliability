#!/bin/bash
# Update & install dependencies
sudo yum update -y
sudo amazon-linux-extras install java-openjdk11 -y
sudo yum install -y git docker

# Start Docker
sudo service docker start
sudo usermod -a -G docker ec2-user

# Install Jenkins
wget -O /etc/yum.repos.d/jenkins.repo \
  https://pkg.jenkins.io/redhat-stable/jenkins.repo
rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
yum install -y jenkins

# Start Jenkins
systemctl enable jenkins
systemctl start jenkins
