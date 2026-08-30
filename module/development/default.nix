{
  inputs,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    # editors
    zed-editor
    vscode

    # build systems
    gnumake
    meson
    ninja
    cmake

    # compilers
    gcc16
    binutils
    clang_22
    llvm_22
    lld_22

    # debuggers
    valgrind
    lldb_22
    gdb

    # misc
    qemu_full
    picocom
  ];

  nixpkgs.config.allowUnfreePackages = [ "vscode" ];
}
