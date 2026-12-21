{
  config,
  lib,
  modulesPath,
  ...
}:
{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  # boot.loader.systemd-boot.enable = true;
  boot.loader.limine.enable = true;

  # boot entrys
  boot.loader.limine.extraEntries = ''
    /Windows
        protocol: efi
        path: uuid(a39cb626-c35b-4fa0-b114-9d0f798d94d7):/EFI/Microsoft/Boot/bootmgfw.efi

    /Arch Linux
        protocol: efi
        path: uuid(a270aae4-353d-4c89-a21b-ac36182ead1e):/EFI/systemd/systemd-bootx64.efi
  '';
  boot.loader.limine.extraConfig = ''
    timeout: 20
  '';

  boot.loader.efi.canTouchEfiVariables = false;

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "ahci"
    "usbhid"
  ];
  boot.initrd.kernelModules = [ ];

  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/5f8c5909-4b97-4977-8344-8186af286b61";
    fsType = "btrfs";
    options = [
      "compress=zstd"
      "subvol=@"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/5f8c5909-4b97-4977-8344-8186af286b61";
    fsType = "btrfs";
    options = [
      "compress=zstd"
      "subvol=@home"
    ];
  };

  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/5f8c5909-4b97-4977-8344-8186af286b61";
    fsType = "btrfs";
    options = [
      "compress=zstd"
      "noatime"
      "subvol=@nix"
    ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/6C1A-825F";
    fsType = "vfat";
    options = [
      "fmask=0022"
      "dmask=0022"
    ];
  };

  # extra drives
  fileSystems."/mnt/d" = {
    device = "/dev/disk/by-uuid/6128BBCC5CA3C48E";
    fsType = "ntfs3";
    options = [
      "uid=1000"
      "gid=1000"
      "windows_names"
    ];
  };
  fileSystems."/mnt/e" = {
    device = "/dev/disk/by-uuid/0AAA6E7BAA6E62E5";
    fsType = "ntfs3";
    options = [
      "uid=1000"
      "gid=1000"
      "windows_names"
    ];
  };
  fileSystems."/mnt/f" = {
    device = "/dev/disk/by-uuid/C07EDEBF7EDEAD82";
    fsType = "ntfs3";
    options = [
      "uid=1000"
      "gid=1000"
      "windows_names"
    ];
  };
  fileSystems."/mnt/q" = {
    device = "/dev/disk/by-uuid/77D4EF3025CC26ED";
    fsType = "ntfs3";
    options = [
      "uid=1000"
      "gid=1000"
      "windows_names"
    ];
  };

  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
