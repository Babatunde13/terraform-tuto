locals {
  extra_tag = "extra-tag"
}

resource "aws_instance" "instance" {
  ami           = var.ami
  instance_type = var.instance_type

  tags = {
    Name        = var.instance_name
    Description = "Instsnce created with IAC by Babatunde Koiki"
    CreatedBy   = "Babatunde Koiki"
    ManagedWith = "IAC"
    ExtraTag    = local.extra_tag
  }
}

resource "aws_db_instance" "db_instance" {
  count               = var.db_exists ? 0 : 1
  allocated_storage   = 20
  storage_type        = "gp2"
  engine              = var.db.engine == "" ? "postgres" : var.db.engine
  engine_version      = "12.4"
  instance_class      = "db.t2.micro"
  name                = var.db.name
  username            = var.db.user
  password            = var.db.password
  skip_final_snapshot = true
}