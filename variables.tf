variable "subnet_count" {
  type    = number
  default = 2

}

variable "ec2_instance_count" {
  type    = number
  default = 1

}

variable "ec2_instance_config_list" {
  type = list(object({
    instance_type = string
    ami           = string
  }))

  # 1. Ensure t2.micro is only used 
  # 2. Ensure ubuntu images are only used

  validation {
    condition = alltrue([
      for config in var.ec2_instance_config_list : contains(["ngnix", "ubuntu"], config.ami)

    ])
    error_message = "At least one of the provided \"ami\" value is not supported. \nSupported \"ami\" values: \"ubuntu\" and \"nginx\"."
  }
}

