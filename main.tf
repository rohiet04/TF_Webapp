module "RG" {
    source = "./MODULES/RG"
}

module "RGDATAREAD" {
   source = "./MODULES/RGDATAREAD"
}

module "APPLINUX" {
   source = "./MODULES/APPLINUX"
  linuxappname = var.linuxappname
}


