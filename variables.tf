variable "do_token" {
  type        = string
  description = "DigitalOcean API Token"
}

variable "region" {
  type    = string
  default = "nyc1"
}

variable "wp_vm_count" {
  type        = number
  default     = 2
  description = "Quantidade de droplets para o WordPress"

  validation {
    condition     = var.wp_vm_count > 1
    error_message = "O número de droplets deve ser maior ou igual a 1"
  }
}
