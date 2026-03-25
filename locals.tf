locals {
  subnet_cidrs_clean = {
    for name, cidr in var.subnet_cidrs :
    lower(trimspace(name)) => trimspace(cidr)
  }

 mod_tags = merge( 
  var.base_tags, 
  {
    manager = "Dan Ali (NetMod v1.0.1)"
  } 
  )

}