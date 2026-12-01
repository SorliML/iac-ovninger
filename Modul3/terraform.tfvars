kortnavn       = "may88"
project        = "tisip-iac"
location       = "norwayeast"
ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIL37ZclQfhcy9txKRG9Nw/jdyGvYE9M43eJezcwm2Ufd iac-kurs"

nsg_rules = [
  {
    name     = "allow_ssh"
    priority = 100
    port     = "22"
  }
]