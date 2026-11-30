variable "region" {
 description = "AWS Region"
 type = string 
}

variable "aws_ami" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "key_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "bucket" {
  type = string
}

variable "engine" {
  type = string
}

variable "instance_class" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "allocated_storage" {
  type = number
}

variable "skip_final_snapshot" {
  type = bool
}
