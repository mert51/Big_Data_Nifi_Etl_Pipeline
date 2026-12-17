# HANDOFF
Son güncelleme: 17 Aralık 2026

## Amaç ve mimari
- SWE 307 Proje 5, teslim 24 Aralık 2026
- EC2-1 MongoDB (expense), EC2-2 MySQL (emp, dept)
- Mac'te NiFi → HDFS → Hive `big25`, JSON
- Ayrıntı: PROJE_PLANI.md, kurallar: AGENTS.md

## Yapılanlar
- Proje tanımı, README ve CSV'ler incelendi
- PROJE_PLANI.md, AGENTS.md, HANDOFF.md oluşturuldu
- 0.1 Mac kontrolü ve 0.2 Homebrew tamam
- 0.4–0.6 proje klasörü, git, CSV'ler tamam (commit 927017d)
- 0.3 Zulu 8 (1.8.0_514) ve Zulu 21 (21.0.13.1) kuruldu, doğrulandı

## Sıradaki adım
- Üç .md dosyasını projeye ekleyip commit; sonra Aşama 1.1 (AWS bölgesi)

## Ortam bilgileri
- Proje klasörü: `~/Desktop/BIG_DATA/swe307-pro5`
- Mac: Apple Silicon (arm64), macOS 27.2.1, 8 GB RAM, 65 GB boş
- Homebrew 7.0.19
- Java: 21, 17, 11, 8 (`java_home` varsayılanı artık 21)
- `JAVA_TOOL_OPTIONS` ile dil en_US ayarlı (kalsın)
- Mevcut MySQL: 26.7.0 (Homebrew)
- AWS bölgesi: ?
- EC2-1 public IP: ?
- EC2-2 public IP: ?
- Şifreler bu dosyaya yazılmaz

## Açık noktalar / riskler
- W13 slaytlarının ekran görüntüsü içeren sayfaları okunamadı (W13-NiFi-Hive: 7-9, 13-14, 16; MySQL-AWS: 2-5, 7)
- 8 GB RAM: servislere bellek sınırı verilecek
- MySQL 26.7 ile Hive 4.0.1 metastore uyumu denenmedi (Aşama 5'te bakılacak)
