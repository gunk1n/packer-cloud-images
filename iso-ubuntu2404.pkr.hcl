source "qemu" "example" {
  iso_url           = "https://releases.ubuntu.com/24.04/ubuntu-24.04.1-live-server-amd64.iso"
  iso_checksum      = "sha256:e240e4b801f7bb68c20d1356b60968ad0c33a41d00d828e74ceb3364a0317be9"
  output_directory  = "iso-ubuntu2404"
  shutdown_command  = "echo '{{ lin_pass }}' | sudo -S shutdown -P now"
  disk_size         = "10G"
  cpus              = "2"
  format            = "raw"
  accelerator       = "kvm"
  ssh_username      = "administrator"
  ssh_password      = "{{ lin_pass }}"
  ssh_timeout       = "40m"
  vm_name           = "iso-ubuntu2404.raw"
  net_device        = "virtio-net"
  disk_interface    = "virtio"
  boot_wait         = "10s"
  net_bridge        = "virbr0"
  vnc_use_password  = "true"
  qmp_enable        = "true"
  vnc_bind_address = "0.0.0.0"
  vnc_port_min      = "5900"
  vnc_port_max      = "5900"
  efi_boot          = false # режим efi или legacy

  boot_command = [
        "e<down><down><down><end>",
        " autoinstall ds=nocloud;",
        "<F10>"
    ]

  http_directory  = "http"
  cd_files = [
        "./http/ubuntu/meta-data",
        "./http/ubuntu/user-data"]
  cd_label = "cidata"

  qemuargs = [
    ["-display", "none"],
    ["-m", "4G"]
  ]
}
######
build {
    sources = ["source.qemu.example"]
    provisioner "file"{
        source = "http/"
        destination = "/tmp"
    }

    provisioner "shell" {
      execute_command = "sudo {{ .Path }}"
      inline = [
        "apt update",
        "apt -y upgrade",
        "cp /tmp/ubuntu/user-data /root/user-data",
        "cloud-init clean"
        ]
    }
  }
