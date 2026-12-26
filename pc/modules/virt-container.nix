{ config, ... }:
{
    programs.virt-manager.enable = true;
    users.groups.libvirtd.members = ["user"];
    virtualisation.libvirtd.enable = true;
    virtualisation.spiceUSBRedirection.enable = true;

    virtualisation.podman = {
        enable = true;
        dockerCompat = true;
    };

    programs.appimage = {
        enable = true;
        binfmt = true;
    };

}
