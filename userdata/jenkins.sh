#!/bin/bash
exec > /var/log/user-data.log 2>&1
set -x

apt update -y
apt install -y ca-certificates curl gnupg git lsb-release

# Install Docker (APT method – cloud-init safe)
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
gpg --dearmor -o /usr/share/keyrings/docker.gpg

echo \
"deb [arch=amd64 signed-by=/usr/share/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu noble stable" | \
tee /etc/apt/sources.list.d/docker.list

apt update -y
apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

systemctl enable docker
systemctl start docker

# Install docker-compose binary
curl -L https://github.com/docker/compose/releases/download/v2.24.5/docker-compose-linux-x86_64 \
-o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Detect attached EBS (Nitro-safe)
DEVICE=$(lsblk -dpno NAME | grep -v nvme0n1 | head -1)
mkfs.ext4 $DEVICE || true
mkdir -p /data
mount $DEVICE /data
echo "$DEVICE /data ext4 defaults,nofail 0 2" >> /etc/fstab

# Jenkins
mkdir -p /opt/jenkins
git clone https://github.com/saikkumar765-design/jenkins-docker-compose.git /opt/jenkins
cd /opt/jenkins
/usr/local/bin/docker-compose up -d
