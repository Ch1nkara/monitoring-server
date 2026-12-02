output "public_ip" {
  description = "Public IP address of the VPS"
  value       = data.oci_core_vnic.primary.public_ip_address
}

output "ssh_command" {
  description = "SSH command to reach the VPS"
  value       = "ssh ubuntu@${data.oci_core_vnic.primary.public_ip_address}"
}

