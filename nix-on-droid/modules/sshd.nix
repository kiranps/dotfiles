{pkgs, ...}: let
  homeDir = "/data/data/com.termux.nix/files/home";

  authorizedKeys = pkgs.writeText "authorized_keys" ''
    ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICAtWWHXQ+myNK1ZJTdpSa+txP3YAEssYMRUfboSJrvM
  '';

  sshdConfig = pkgs.writeText "sshd_config" ''
    Port 8022

    HostKey ${homeDir}/.ssh/ssh_host_ed25519_key
    PidFile ${homeDir}/.ssh/sshd.pid

    PasswordAuthentication no
    KbdInteractiveAuthentication no
    PubkeyAuthentication yes
    AuthorizedKeysFile ${authorizedKeys}
    PermitRootLogin no

    Subsystem sftp internal-sftp
  '';

  sshdStart = pkgs.writeShellScript "sshd-start" ''
    mkdir -p "$HOME/.ssh"
    chmod 700 "$HOME/.ssh"

    if [ ! -f "$HOME/.ssh/ssh_host_ed25519_key" ]; then
      ${pkgs.openssh}/bin/ssh-keygen \
        -t ed25519 \
        -f "$HOME/.ssh/ssh_host_ed25519_key" \
        -N ""
    fi

    exec ${pkgs.openssh}/bin/sshd \
      -D -e -f ${sshdConfig}
  '';
in {
  environment.packages = [
    pkgs.openssh
  ];

  services.runit.services.sshd = {
    enable = true;
    command = "${sshdStart}";
  };
}
