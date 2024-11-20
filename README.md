# packer-cloud-images

run pipeplane 
OS=img-ubuntu2404
OS=iso-ubuntu2404

```
apt install -y qemu-kvm virt-manager libvirt-daemon-system virtinst libvirt-clients bridge-utils
mkdir /etc/qemu
echo 'allow virbr0' > /etc/qemu/bridge.conf
chmod u+s /usr/lib/qemu/qemu-bridge-helper
usermod -a -G kvm gitlab-runner

virsh net-edit --network default
<network>
  <name>default</name>
  <uuid>8b64f827-7808-444e-a1cf-893826455263</uuid>
  <forward mode='nat'/>
  <bridge name='virbr0' stp='on' delay='0'/>
  <mac address='52:54:00:99:ab:e1'/>
  <ip address='192.168.122.1' netmask='255.255.255.0'>
    <dhcp>
      <range start='192.168.122.2' end='192.168.122.10'/>
      <host mac='52:54:00:12:34:56' ip='192.168.122.5'/>
    </dhcp>
  </ip>
</network>
```