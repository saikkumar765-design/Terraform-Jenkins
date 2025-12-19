output "elastic_ip" {
  value = aws_eip.jenkins_eip.public_ip
}

output "data_volume_id" {
  value = aws_ebs_volume.jenkins_data.id
}