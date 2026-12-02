output "report_url" {
  description = "URL for report server"
  value       = "http://localhost:${var.report_port}"
}

output "student_id_last4" {
  description = "Last four digit of my student ID"
  value       = var.student_id_last4
}