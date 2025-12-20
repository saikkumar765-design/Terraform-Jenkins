
#  Jenkins Deployment on AWS using Terraform (Docker Compose)

##  Introduction

This project demonstrates how to deploy **Jenkins** on **AWS EC2** using **Terraform** with **Docker Compose**.
It is written in a beginner-friendly and professional manner so that **anyone with no prior Terraform or AWS experience** can successfully run it.

After execution, Jenkins will be:
- Installed automatically
- Running inside Docker
- Accessible via a public IP
- Backed up daily using automated EBS snapshots

---

##  What This Project Does

When you run `terraform apply`, Terraform will:

1. Create an EC2 instance (Ubuntu 24.04)
2. Attach an Elastic IP
3. Attach and mount an EBS volume
4. Install Docker and Docker Compose
5. Clone Jenkins Docker Compose from GitHub
6. Start Jenkins automatically
7. Configure daily EBS snapshots

 **No manual installation is required.**

---

##  Technologies Used

| Technology | Purpose |
|-----------|--------|
| Terraform | Infrastructure as Code |
| AWS EC2 | Jenkins Server |
| AWS EBS | Persistent Storage |
| AWS DLM | Automated Daily Snapshots |
| Docker | Container Runtime |
| Docker Compose | Jenkins Deployment |
| GitHub | Docker Compose Repository |
| Ubuntu 24.04 | Operating System |

---

## 📁 Project Structure

```
terraform-jenkins/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── backend.tf
│
├── modules/
│   ├── ec2/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── security_group/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │
│   └── ebs_snapshot/
│       ├── main.tf
│       └── variables.tf
│
└── userdata/
    └── jenkins.sh

```

---

##  Prerequisites

### 1️⃣ AWS Account
- Create an AWS account
- Create an IAM user with programmatic access
- Required permissions:
  - EC2
  - EBS
  - IAM
  - VPC
  - DLM

---

### 2️⃣ Install Git

Check if Git is installed:
```bash
git --version
```

Download if not installed:
https://git-scm.com/downloads

---

### 3️⃣ Install Terraform

Verify:
```bash
terraform -version
```

Download Terraform:
https://developer.hashicorp.com/terraform/downloads

---

### 4️⃣ Install AWS CLI

Verify:
```bash
aws --version
```

Download AWS CLI:
https://aws.amazon.com/cli/

---

##  Configure AWS Credentials

Run:
```bash
aws configure
```

Provide:
```
AWS Access Key ID     : <YOUR_ACCESS_KEY>
AWS Secret Access Key : <YOUR_SECRET_KEY>
Default region name  : ap-south-1
Default output format: json(Optional)
```

---

##  How to Execute the Project

### Step 1: Clone the Repository
```bash
git clone https://github.com/saikkumar765-design/Terraform-Jenkins.git
cd Terraform-Jenkins
```

---

### Step 2: Initialize Terraform
```bash
terraform init
```

---

### Step 3: Validate Configuration
```bash
terraform validate
```

---

### Step 4: Review Execution Plan
```bash
terraform plan
```

---

### Step 5: Apply Infrastructure
```bash
terraform apply
```

Type:
```
yes
```

### Optional (Non-interactive):
```bash
terraform apply -auto-approve
```

---

##  Access Jenkins

Terraform output:
```
jenkins_url = http://<ELASTIC_IP>:8080
```

Open in browser:
```
http://<ELASTIC_IP>:8080
```

---

##  Jenkins Initial Admin Password

From EC2:
```bash
sudo cat /data/jenkins/secrets/initialAdminPassword
```

OR from container:
```bash
sudo docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

---

##  Verify Jenkins Container

```bash
sudo docker ps
```

Expected:
```
jenkins   jenkins/jenkins:lts   Up
```

---

##  Persistent Storage

- EBS volume mounted at `/data`
- Jenkins data stored at `/data/jenkins`
- Data persists after reboot or restart

---

##  Automated Daily Snapshots

- Implemented using AWS DLM
- Runs every 24 hours
- Retains 7 snapshots
- Volume identified using tag:
```
Snapshot = true
```

### Verify:
```
EC2 → Lifecycle Manager → Policies
EC2 → Snapshots → Owner: Self
```

---

##  Troubleshooting

| Issue | Solution |
|------|----------|
| Jenkins not reachable | Ensure port **8080** is open in Security Group |
| Container not running | Check `/var/log/user-data.log` |
| No snapshots | Wait 24 hours and verify DLM policy |
| Permission denied | Use `sudo` |

---

##  Destroy Infrastructure

```bash
terraform destroy
```

Optional:
```bash
terraform destroy -auto-approve
```

---

##  Conclusion

This project provides a **fully automated, production-ready Jenkins deployment** using Terraform and Docker.
It follows real-world DevOps best practices and is suitable for learning, interviews, and demonstrations.

---

##  Author

Katta Sai Kumar   
saikkumar765@gmail.com
