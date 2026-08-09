rgp ={
    rg1={
        name="gopu1"
        location ="centralindia"
    }
}

vnetsp ={
    vnet1={
        name="vnet1"
        location="centralindia"
        rgname ="gopu1"
        address_space=["192.168.0.0/16"]
    }
}

subnetsp = {
    subnet1 ={
        name="frontend_subnet"
        resource_group_name ="gopu1"
        virtual_network_name ="vnet1"
        address_prefixes= "192.168.0.1/24"
    }
    subnet1 ={
        name="frontend_subnet"
        resource_group_name ="gopu1"
        virtual_network_name ="vnet1"
        address_prefixes= "192.168.0.2/24"
    }
}

public_ipp = {
    public_ip_name = "publicIP"
  resource_group_name="gopu1"
  location ="centralindia"
  allocation_method = "static"
}

vmp = {
    vm1={
        vm_name = "frontendVM"
        nic_name = "Nic1"
        location = "centralindia"
        resource_group_name="gopu1"
        subnet_name="frontend_subnet"
        virtual_network_name="vnet1"
        pip_name="publicIP"
    }
     vm2={
        vm_name = "backendVM"
        nic_name = "Nic2"
        location = "centralindia"
        resource_group_name="gopu1"
        subnet_name="backend_subnet"
        virtual_network_name="vnet1"
        pip_name="publicIP"
    }

}



