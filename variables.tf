variable "ami_id" {
    type = string
    default = "ami-0220d79f3f480ecf5"
    description = "this is the AMI used for creating EC@ instance"
  
}

variable "instance_type" {
    type = string
    description = "instance type used for cretaing EC2 instance"
    validation {
      condition = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
      error_message = "Please select either t3 micro or small or medium"
    }
}

variable "sg_ids" {
    type = list

}

# optional
variable "tags" {
    type = map
    default = {}
}