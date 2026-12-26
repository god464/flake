{ pkgs, config, ... }:
{
  imports = [ ./disk.nix ];
  boot' = {
    boot = {
      para = [
        "amd_pstate=active"
        "radeon.cik_support=0"
        "amdgpu.cik_support=1"
      ];
      kernelModules = [ "kvm-amd" ];
      availableKernelModules = [
        "nvme"
        "xhci_pci"
        "uas"
        "usbhid"
        "sd_mod"
      ];
      supportedFilesystems = [ "ntfs" ];
    };
    persist.enable = true;
  };
  network' = {
    net.name = "laptop";
    mihomo.enable = true;
  };
  vaultix = {
    settings = {
      hostPubkey = ../../secrets/laptop-host.pub;
      hostKeys = [
        {
          path = "/var/lib/secrets/keys.txt";
          type = "age";
        }
      ];
    };
    secrets.passwd.file = ../../secrets/laptop-passwd.age;
    beforeUserborn = [ "passwd" ];
  };
  nix'.home-manager.enable = true;
  users.users.cl = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
    ];
    createHome = true;
    shell = pkgs.fish;
    hashedPasswordFile = config.vaultix.secrets.passwd.path;
  };
  hardware = {
    cpu.amd.updateMicrocode = true;
    facter.reportPath = ./facter.json;
  };
  programs' = {
    fish.enable = true;
    tmux.enable = true;
    zen.enable = true;
    chromium.enable = true;
    # zed.enable = true;
    # vscode.enable = true;
  };
  desktop'.umbriel.enable = true;
  environment.etc."machine-id" = {
    text = "12d844a4fc17460abb59c9e077267d82";
    mode = "0444";
  };
  services' = {
    gpg.enable = true;
    ssh.hostKey = "/var/lib/ssh/ssh_host_mldsa44_ed25519_key";
  };
}
