variable "rg_name" {
    type = string
    default = "Devops_TF"
    description = "This is the rg name for the vnet"
}

variable "rg_location"{
    type = string
    default = "westus"
}

variable "nsgsname"{
    type = list(string)
    default = ["nsg1","nsg2","nsg3"]
}

variable aksname {
    type = string
    default = "aks01"
}

variable "stgnames" {
  type = list(string)
  default = [ "stg1rohit" , "stg2rohit" ]
}

variable linuxappname {
    type = list(string)
    default = ["Linuxrohitapp01" , "Linuxrohitapp02"]   
}

variable "vnet_name" {
    type = map(object({
      name = string
      vnet_addressspace = string
    }))
    default = {
    vnet1={
           name =  "TFvnet1"
           vnet_addressspace = "10.0.1.0/24"
          }
    vnet2={
           name =  "TFvnet2"
           vnet_addressspace = "10.0.2.0/24"
    }
          }
  }


variable "nsg_rules" {
   type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
        }))

  default = [
    {
    name                       = "AllowWebIn"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    } 
  ]
  description = "The values for each NSG rule "
}


