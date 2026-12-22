# 32-Bit RISC-V (RV32I) Tek Çevrimli İşlemci

BIL303 Dönem Sonu Projesi: SystemVerilog ile tasarlanmış ve EDA Playground'da simüle edilmiş tek çevrimli RV32I işlemci.

## EDA Playground bağlantısı

https://www.edaplayground.com/x/EhBr

## Dosyalar

| Dosya | İçerik |
|---|---|
| `design.sv` | İşlemci modülleri: `alu_32bit`, `register_file`, `imm_gen`, `control_unit`, `program_counter`, `instruction_memory`, `data_memory` ve üst modül `riscv_single_cycle` |
| `testbench.sv` | Saat ve reset üretimi, çevrim çevrim çıktı, sonuç kontrolü ve dalga formu kaydı |
| `program.mem` | Doğrulama programının hex makine kodları |

## Desteklenen komutlar

`add`, `sub`, `and`, `or`, `addi`, `lw`, `sw`, `beq`

## Simülasyon

- Simülatör: Icarus Verilog 12.0 (`-g2012`)
- Sonuç: `SONUC: TEST BASARILI`

| Register / Bellek | Sonuç |
|---|---|
| x1 | 10 |
| x2 | 6 |
| x3 | 16 |
| x4 | 4 |
| x5 | 16 |
| x6 | 0 (dallanma nedeniyle atlandı) |
| x7 | 20 |
| RAM[4] | 16 |
