resource "aws_key_pair" "jenkins_key" {
  key_name   = "jenkins-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}


data "aws_vpc" "default" {
  default = true
}

# -------------------------
# SECURITY GROUP
# -------------------------
module "security_group" {
  source = "./modules/security_group"
  vpc_id = data.aws_vpc.default.id
}
# -------------------------
# EC2 JENKINS SERVER
# -------------------------
module "ec2" {
  source            = "./modules/ec2"
  instance_type     = "t3.micro"
  key_name          = aws_key_pair.jenkins_key.key_name
  security_group_id = module.security_group.sg_id
  user_data         = file("${path.module}/userdata/jenkins.sh")
}

# -------------------------
# DAILY EBS SNAPSHOTS
# -------------------------
module "ebs_snapshot" {
  source    = "./modules/ebs_snapshot"
  volume_id = module.ec2.data_volume_id
}
