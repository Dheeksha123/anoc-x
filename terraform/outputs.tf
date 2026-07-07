output "server_public_ip" {
  value = aws_instance.anocx_node1.public_ip
}

output "ssh_command" {
  value = "ssh -i ~/.ssh/id_ed25519 ubuntu@${aws_instance.anocx_node1.public_ip}"
}
