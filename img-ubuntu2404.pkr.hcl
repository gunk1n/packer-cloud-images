source "qemu" "example" {
  iso_url           = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  iso_checksum      = "file:https://cloud-images.ubuntu.com/noble/current/SHA256SUMS"
  disk_image = "true"
  output_directory  = "img-ubuntu2404"
  shutdown_command  = "echo '{{ lin_pass }}' | sudo -S shutdown -P now"
  disk_size         = "10G"
  cpus              = "2"
  format            = "raw"
  accelerator       = "kvm"
  ssh_username      = "administrator"
  ssh_password      = "{{ lin_pass }}"
  ssh_timeout       = "40m"
  vm_name           = "img-ubuntu2404.raw"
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

  cd_files = [
        "./http/ubuntu/img/meta-data",
        "./http/ubuntu/img/user-data"]
  cd_label = "cidata"

  qemuargs = [
    ["-display", "none"],
    ["-m", "4G"]
  ]
}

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
