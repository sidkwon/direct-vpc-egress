variable "project_id" {
  type        = string
  description = "The Google Cloud Project ID"
}

variable "region" {
  type        = string
  description = "The target Google Cloud region"
  default     = "asia-northeast3"
}

variable "vpc_name" {
  type        = string
  description = "The name of the VPC network"
  default     = "direct-vpc-net"
}

variable "subnet_name" {
  type        = string
  description = "The name of the subnet for Direct VPC Egress"
  default     = "direct-vpc-sub"
}

variable "subnet_cidr" {
  type        = string
  description = "The IP CIDR range for the Direct VPC Egress subnet"
  default     = "10.100.0.0/26"
}

variable "db_instance_name" {
  type        = string
  description = "The name of the Cloud SQL MySQL instance"
  default     = "direct-vpc-mysql-db"
}

variable "db_name" {
  type        = string
  description = "The name of the database to create"
  default     = "demo_db"
}

variable "db_user" {
  type        = string
  description = "The database user"
  default     = "demo_user"
}

variable "db_password" {
  type        = string
  description = "The database user's password"
  sensitive   = true
}

variable "connector_name" {
  type        = string
  description = "The name of the Serverless VPC Access connector"
  default     = "vpc-connector-test"
}

variable "connector_cidr" {
  type        = string
  description = "The IP CIDR range for the VPC connector"
  default     = "10.200.0.0/28"
}
