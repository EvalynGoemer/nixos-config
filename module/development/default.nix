{
  inputs,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    # editors
    zed-editor

    # build systems
    gnumake
    meson
    ninja
    cmake

    # C/CXX
    llvmPackages_23.clang-tools
    llvmPackages_23.clang
    llvmPackages_23.llvm
    llvmPackages_23.lld
    gcc16
    binutils

    # rust
    rustc
    cargo
    clippy
    rustfmt
    rust-analyzer

    # lsp servers
    bash-language-server
    lua-language-server
    typescript-language-server

    # python
    (python3.withPackages (
      ps: with ps; [
        python-lsp-server
        uv
      ]
    ))

    # misc
    qemu_full
    onefetch
    valgrind
    picocom
    nodejs
    bear
    lldb
    gdb
    jq
  ];
}
