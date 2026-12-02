variable "student_id_last4" {
  description = "Last four digits of my student ID"
  type        = string
}

variable "report_port" {
  description = "published port to container port 80"
  type        = number
  default     = 8800
}