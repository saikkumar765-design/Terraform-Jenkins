output "jenkins_url" {
  value = "http://${module.ec2.elastic_ip}:8080"
}

output "Instance_ip" {
  value = module.ec2.elastic_ip
}
