{ config, pkgs, lib, username, ... }:

let
  cfg = config.roles.workstation;
  rutubeCert = ''
    -----BEGIN CERTIFICATE-----
    MIIE5DCCA0ygAwIBAgIJAP8LVhGROHBsMA0GCSqGSIb3DQEBCwUAMIGbMQswCQYD
    VQQDDAJDQTEXMBUGCgmSJomT8ixkARkWB3ZzcGhlcmUxFTATBgoJkiaJk/IsZAEZ
    FgVsb2NhbDELMAkGA1UEBhMCVVMxEzARBgNVBAgMCkNhbGlmb3JuaWExHTAbBgNV
    BAoMFHZjLTUwMS5vc3QucnV0dWJlLnJ1MRswGQYDVQQLDBJWTXdhcmUgRW5naW5l
    ZXJpbmcwHhcNMjUwNzA5MTAxMTEzWhcNMjcwNzA5MTAxMTEzWjAsMR0wGwYDVQQD
    DBR2Yy01MDEub3N0LnJ1dHViZS5ydTELMAkGA1UEBhMCVVMwggGiMA0GCSqGSIb3
    DQEBAQUAA4IBjwAwggGKAoIBgQDeMDPuMx1wQhyeVbTCG0E69MAcH2RV88Z6UYV9
    kN+8PYF6Dp8RSuC3DJsEGe9KV9lyJkj3yqiphRsNle0mpEgSdrutbWQjyysLar6f
    V2jWTI4rp+afZY37WWezAo4DhkWA+Xvn+vj+I9o7XYbp8vD64CAgt6XHcPEdtxfC
    XpyIBvBgYsJyJlzTcULWFkqPfi/iP3mdV8tR08+Hbbwa+e0HX6giqkq7tf1nkoen
    rHWWdIc1z8fUVuk7BpsY2YES9D1FK+zGSTFFpmGVydjE5fh7ULlcTcrKDDPCBhSe
    l0t/sM8xbplkHPcACXGOPeEUuyyShnZ/PsZjIivZVZTXFZz0H8lfCEG7SkHd3fLK
    k/ewrNFAjMCRe4q/vOI1Wx5jQhCVMspFx2b1hLMdlTQoM1L44bUEjSp0SN1yaTPv
    KTCJeS7mlV+EPqc0WvUgL7carQKoZHdGhUioLh+v4UgxJx6UJpFIMMSALna/bG4l
    OoSrQvGzCx7ObekweckyY3jMdWsCAwEAAaOBmDCBlTAfBgNVHREEGDAWghR2Yy01
    MDEub3N0LnJ1dHViZS5ydTALBgNVHQ8EBAMCA6gwHwYDVR0jBBgwFoAUP3aQOiLm
    jGb+shkXM2ObdDG60owwRAYIKwYBBQUHAQEEODA2MDQGCCsGAQUFBzAChihodHRw
    czovL3ZjLTUwMS5vc3QucnV0dWJlLnJ1L2FmZC92ZWNzL2NhMA0GCSqGSIb3DQEB
    CwUAA4IBgQBdfYjCGWCH9DcJxKmXOYEZggemcI7fZi1Ax3MrAV/UTt15AfbyaI+I
    jBZOeUp8eokQFa66TGnMVGQPVe1+3Qq4ErBsIr0RowxZiUdOEli9dCg3moa8jRtg
    VZyVqWCRKol6B9QLayPUYcrB69KOW608St6Y7jLzbTBRi8vKtc45nGB+Gh2gWIBi
    ilyY4WeSTi5632aB/COn7qHtQ1vhNc2u2BlnayIF52gpoQf2WrPOV6j2rFK7g+fB
    pinBlintAksCzGiOvbbbpaIoqxs+7GUkq0fSEkNVIW7gKbF9WpLRAocn5Dc2qbRf
    FPQUglDMSzY+MpOUiIdPPcXKCajc3FD8Ajq6OHH6okRoeg3fFgNx8/0M6Y//W7VA
    hR5mqHGO/L0JjCoBRWbONyPgnPW8uXCrT1Y8qLb/+JH62tl2M6h8sBIWOXCYf2vQ
    CQIk+uoLSMMg4dF/rHz05n8Sg9rht9OWahfwmGfUcZzTpynOo6EtPc6mhMEbiCMk
    2KvgORngZSQ=
    -----END CERTIFICATE-----
  '';
in
{
  config = lib.mkIf cfg {
    programs.nix-ld.enable = true;
    programs.adb.enable = true;

    security.pki.certificates = [ rutubeCert ];
    services.gnome.gcr-ssh-agent.enable = false;
    programs.ssh.startAgent = true;

    home-manager.users.${username} = {
      home.packages = with pkgs; [
        python3
        ansible_2_16
        ansible-lint
        molecule
        dropbear
        sshfs
        openssl
        yamlfmt
        go
        rsync
        opencode
        nmap
        traceroute
        netcat
        uv
        magic-wormhole
        caligula
      ];

      programs.direnv = {
        enable = true;
        enableZshIntegration = true;
        nix-direnv.enable = true;
      };
    };
  };
}
