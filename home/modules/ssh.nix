{
  pkgs,
  lib,
  ...
}: {
  programs.ssh = {
    enable = true;
    # No generated `Host *` block: OpenSSH's own defaults apply.
    enableDefaultConfig = false;

    settings."github.com" = {
      HostName = "github.com";
      User = "git";
      IdentityFile = "~/.ssh/id_ed25519";
      AddKeysToAgent = "yes";

      # macOS keychain integration for the key passphrase (was in ~/.ssh/config).
      UseKeychain = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin "yes";
    };
  };

  # ssh-agent as a user service uses systemd (Linux only); macOS uses launchd.
  services.ssh-agent.enable = lib.mkIf pkgs.stdenv.hostPlatform.isLinux true;
}
