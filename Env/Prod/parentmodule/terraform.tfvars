rgs = {
  rg1 = {
    rg_name  = "rg_prod"
    location = "centralindia"
  }

  rg2 = {
    rg_name  = "rg_prod_new"
    location = "centralindia"
  }
   rg3 = {
    rg_name  = "rg_prod_new1"
    location = "centralindia"
  }
}

vnets = {
  vnet1 = {
    vnet_name     = "vnet_prod"
    rg_name       = "rg_prod"
    location      = "centralindia"
    address_space = ["10.40.0.0/16"]
  }
}

snets = {
  snet1 = {
    subnet_name      = "frontend_subnet"
    rg_name          = "rg_prod"
    vnet_name        = "vnet_prod"
    address_prefixes = ["10.40.1.0/24"]
  }
  snet2 = {
    subnet_name      = "backend_subnet"
    rg_name          = "rg_prod"
    vnet_name        = "vnet_prod"
    address_prefixes = ["10.40.2.0/24"]
  }
  snet3 = {
    subnet_name      = "AzureBastionSubnet"
    rg_name          = "rg_prod"
    vnet_name        = "vnet_prod"
    address_prefixes = ["10.40.3.0/26"]
  }
}

pips = {
  pip1 = {
    pip_name          = "publicip"
    rg_name           = "rg_prod"
    location          = "centralindia"
    allocation_method = "Static"
  }
}

nics = {
  nic1 = {
    nic_name                      = "frontend_nic"
    rg_name                       = "rg_prod"
    location                      = "centralindia"
    vnet_name                     = "vnet_prod"
    subnet_name                   = "frontend_subnet"
    private_ip_address_allocation = "Dynamic"
    ip_name                       = "internal"
  }
  nic2 = {
    nic_name                      = "backend_nic"
    rg_name                       = "rg_prod"
    location                      = "centralindia"
    vnet_name                     = "vnet_prod"
    subnet_name                   = "backend_subnet"
    private_ip_address_allocation = "Dynamic"
    ip_name                       = "internal"
  }
}

nsg = {
  nsg1 = {
    nsg_name               = "nsg_prod"
    location               = "centralindia"
    rg_name                = "rg_prod"
    security_name          = "prod_security"
    priority               = "100"
    direction              = "Inbound"
    protocol               = "Tcp"
    destination_port_range = "80"
  }

  nsg2 = {
    nsg_name               = "nsg_prod"
    location               = "centralindia"
    rg_name                = "rg_prod"
    security_name          = "prod_security"
    priority               = "110"
    direction              = "Inbound"
    protocol               = "Tcp"
    destination_port_range = "443"
  }

  nsg3 = {
    nsg_name               = "nsg_prod"
    location               = "centralindia"
    rg_name                = "rg_prod"
    security_name          = "prod_security"
    priority               = "120"
    direction              = "Inbound"
    protocol               = "Tcp"
    destination_port_range = "22"
  }
}

bastion = {
  bastion1 = {
    bastion_name = "bastion_prod"
    rg_name      = "rg_prod"
    location     = "centralindia"
    vnet_name    = "vne2t_prod"
    subnet_name  = "AzureBastionSubnet"
    pip_name     = "publicip"
  }
}
vms = {
  vm1 = {
    vmname         = "forntendvmprod"
    rg_name        = "rg_prod"
    location       = "centralindia"
    size           = "Standard_B2ts_v2"
    admin_username = "devopsadmin"
    nic_name       = "frontend_nic"
    bastion_name   = "bastion_prod"
    kv_name        = "prodkvnew"
    rgname         = "omrg"
    vm_password    = "password"
  }

  vm2 = {
    vmname         = "backendvmprod"
    rg_name        = "rg_prod"
    location       = "centralindia"
    size           = "Standard_B2ts_v2"
    admin_username = "devopsadmin"
    nic_name       = "backend_nic"
    bastion_name   = "bastion_prod"
    rgname         = "omrg"
    vm_password    = "password"
    kv_name        = "prodkvnew"
  }
}
