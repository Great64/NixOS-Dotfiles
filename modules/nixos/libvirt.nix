{ pkgs, ... }:

{
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  users.users.great.extraGroups = [ "libvirtd" ];

  # NixOS doesn't auto-create the default NAT network libvirtd needs for VM networking
  systemd.services.libvirtd-default-net = {
    description = "define/autostart libvirt default NAT network";
    after = [ "libvirtd.service" ];
    requires = [ "libvirtd.service" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig.Type = "oneshot";
    script = ''
      NET_XML=$(mktemp)
      cat > "$NET_XML" << 'EOF'
      <network>
        <name>default</name>
        <forward mode='nat'/>
        <bridge name='virbr0' stp='on' delay='0'/>
        <ip address='192.168.122.1' netmask='255.255.255.0'>
          <dhcp>
            <range start='192.168.122.2' end='192.168.122.254'/>
          </dhcp>
        </ip>
      </network>
      EOF
      ${pkgs.libvirt}/bin/virsh net-info default >/dev/null 2>&1 || ${pkgs.libvirt}/bin/virsh net-define "$NET_XML"
      ${pkgs.libvirt}/bin/virsh net-autostart default
      ${pkgs.libvirt}/bin/virsh net-info default | grep -q "Active:.*yes" || ${pkgs.libvirt}/bin/virsh net-start default
      rm -f "$NET_XML"
    '';
  };
}
