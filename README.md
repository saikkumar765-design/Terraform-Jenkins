#  Jenkins Deployment on AWS using Terraform (Docker Compose)

## 📌 Project Overview

This project demonstrates how to deploy a **Jenkins server on AWS using Terraform**, following **real-world DevOps best practices**.

### Key Features
- Infrastructure provisioned using **Terraform (modular design)**
- Jenkins deployed using **Docker & Docker Compose**
- Jenkins data persisted on **EBS volume**
- **Elastic IP** assigned to Jenkins server
- **Daily automated EBS snapshots** using AWS DLM
- Jenkins Docker Compose maintained in **GitHub**
- Fully automated Jenkins installation using **EC2 user-data**

---

##  Architecture Overview


---

##  Technologies Used

| Tool | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS EC2 | Jenkins Server |
| AWS EBS | Persistent Storage |
| AWS DLM | Automated Snapshots |
| Docker | Container Runtime |
| Docker Compose | Jenkins Deployment |
| GitHub | Jenkins Compose Repo |
| Ubuntu 24.04 | Operating System |

---

## 📁 Project Structure


---

#  How to Run This Project from Scratch

This section explains **everything required** to execute the project on a **new machine**.

---

##  Prerequisites

###  AWS Account
- Active AWS account
- IAM user with permissions:
  - EC2
  - VPC
  - EBS
  - IAM
  - DLM

---



### Install terraform 

wget https://releases.hashicorp.com/terraform/1.8.5/terraform_1.8.5_linux_amd64.zip
unzip terraform_1.8.5_linux_amd64.zip
sudo mv terraform /usr/local/bin/

terraform -version

### Install AWS-CLI

curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o awscliv2.zip
unzip awscliv2.zip
sudo ./aws/install

aws --version

### Configure AWS Credentials with below command

aws configure

### Clone the Repository

git clone https://github.com/saikkumar765-design/Terraform-Jenkins.git

cd Terraform-Jenkins

### Review & Update Variables

Open variables.tf and verify:

AWS region

Instance type

Key name

VPC ID (if required)

### Initialize Terraform

terraform init

### Validate Terraform Configuration

terraform validate

### terraform plan(Dry Run)

terraform plan

### Apply Infrastructure

terraform apply -auto-approve

### Access Jenkins

jenkins_url = http://<ELASTIC_IP>:8080


## 🔑 Jenkins Initial Admin Password

### From EC2 Host
sudo cat /data/jenkins/secrets/initialAdminPassword

### From Docker Container
sudo docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword


### Verify Jenkins Container
sudo docker ps


# Persistent Storage (EBS)

### Jenkins data stored in:

/data/jenkins


# Daily Automated Snapshots

## How It Works

AWS DLM policy

Runs every 24 hours

Retains 7 snapshots

Targets EBS volume with tag:
Snapshot = true

## How to Verify

EC2 → Lifecycle Manager → Policies
EC2 → Snapshots → Owner: Self

#  Troubleshooting

| Issue | Solution |
|------|----------|
| Jenkins not reachable | Check security group rules (port **8080** must be open) |
| Container not running | Check cloud-init logs at `/var/log/user-data.log` |
| No snapshots created | Wait at least **24 hours** and verify DLM policy |
| Permission denied | Run commands with `sudo` |


# Destroy Infrastructure (Cleanup)

terraform destroy

Optional : 
terraform destroy -auto-approve


# Conclusion

This project demonstrates a production-ready Jenkins deployment using Terraform and Docker with automated backups and clean infrastructure management.

It reflects real-world DevOps practices used in modern cloud environments.




