{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # FPGA open-source toolchain (OSS CAD Suite相当を個別パッケージで)
    yosys # RTL合成
    nextpnr # 配置配線 (himbaechel/gowin含む)
    python3Packages.apycula # Gowinビットストリーム生成 (gowin_pack)
    openfpgaloader # ボードへの書き込み

    # シミュレーション・検証
    verilator
    iverilog
    surfer # 波形ビューア
    sby # 形式検証
  ];
}
