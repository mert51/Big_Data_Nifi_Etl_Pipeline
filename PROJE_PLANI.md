# SWE 307 Proje 5: NiFi ile ETL — Proje Planı
Teslim: **24 Aralık 2026 Perşembe, derste**

## Mimari
- EC2-1 (Amazon Linux 2023): MongoDB, 27017 — `big25.expense`
- EC2-2 (Amazon Linux 2023): MySQL, 3306 — `big25.emp`, `big25.dept`
- Mac (yerel): NiFi → HDFS → Hive (`big25`), veriler JSON formatında
- Mac (yerel): Hive metastore için MySQL

## Sürümler
| Bileşen | Sürüm | Not |
|---|---|---|
| Java (Hadoop, Hive) | Zulu 8 | Hive 4.0.1, Java 8 ister |
| Java (NiFi) | Zulu 21 | NiFi 2.x, Java 21 ister |
| Hadoop | 3.3.6 | Hive 4.0.1 ile uyumlu |
| Hive | 4.0.1 | W12 slaytındaki sürüm |
| NiFi | 2.13.0 | PutHDFS için hadoop NAR'ları ayrıca indirilecek |
| MongoDB | 8.0 | EC2-1, yum |
| MySQL | 8.4 LTS | EC2-2, yum |

## Aşama 0 — Mac hazırlığı (17 Aralık)
- [x] 0.1 Çip ve macOS sürümü, boş disk (en az 15 GB), RAM kontrolü
- [x] 0.2 Homebrew
- [x] 0.3 Zulu 8 ve Zulu 21
- [x] 0.4 IntelliJ IDEA projesi `swe307-pro5`, `git init`
- [x] 0.5 Klasörler: `data/ ec2/ conf/ nifi/ hive/ docs/`
- [x] 0.6 Hocanın deposundan CSV'leri indirme

## Aşama 1 — AWS (18 Aralık)
- [ ] 1.1 Bölge seçimi (iki makine aynı bölgede)
- [ ] 1.2 `sg-mongo`: 22 (EC2 Instance Connect prefix list), 27017 (yalnız My IP)
- [ ] 1.3 `sg-mysql`: 22 (EC2 Instance Connect prefix list), 3306 (yalnız My IP)
- [ ] 1.4 EC2-1 ve EC2-2: Amazon Linux 2023, x86_64, public IP açık
- [ ] 1.5 Tarayıcıdan EC2 Instance Connect ile bağlanma
- [ ] 1.6 Public IP'leri HANDOFF.md'ye yazma (stop/start sonrası değişir)

## Aşama 2 — EC2-2: MySQL (yum) (18 Aralık)
- [ ] 2.1 MySQL community repo rpm'i, `sudo yum install mysql-community-server`
- [ ] 2.2 `systemctl enable --now mysqld`, geçici root şifresini değiştirme
- [ ] 2.3 `big25` veritabanı, yalnız okuma yetkili `nifi` kullanıcısı
- [ ] 2.4 `emp`, `dept` tabloları
- [ ] 2.5 CSV yükleme: KING'in `mgr` değeri `\000` → NULL, boş `comm` → NULL, `hiredate` → DATE
- [ ] 2.6 Kontrol: emp 14, dept 4 satır
- [ ] 2.7 Mac'ten 3306 bağlantı testi (IntelliJ Database)

## Aşama 3 — EC2-1: MongoDB (yum) (19 Aralık)
- [ ] 3.1 `mongodb-org-8.0` repo dosyası, `sudo yum install -y mongodb-org`
- [ ] 3.2 Yönetici ve `nifi` (read) kullanıcıları, authorization açma
- [ ] 3.3 `bindIp: 0.0.0.0` (kimlik doğrulama açıldıktan sonra)
- [ ] 3.4 CSV temizliği: başlık ve değerlerdeki virgül sonrası boşluklar
- [ ] 3.5 `mongoimport` → `big25.expense`
- [ ] 3.6 Kontrol: 176 belge
- [ ] 3.7 Mac'ten 27017 bağlantı testi

## Aşama 4 — Mac: Hadoop HDFS (19 Aralık)
- [ ] 4.1 Remote Login açma, `ssh localhost` şifresiz
- [ ] 4.2 Hadoop 3.3.6 indirme, ortam değişkenleri
- [ ] 4.3 `hadoop-env.sh`, `core-site.xml`, `hdfs-site.xml`, `mapred-site.xml`, `yarn-site.xml`
- [ ] 4.4 `hdfs namenode -format` (yalnız bir kez)
- [ ] 4.5 HDFS ve YARN başlatma, `jps`, http://localhost:9870

## Aşama 5 — Mac: Hive (20 Aralık)
- [ ] 5.1 Yerel MySQL, `metastore` veritabanı ve `hive` kullanıcısı
- [ ] 5.2 Hive 4.0.1, `hive-config.sh` içine HADOOP_HOME
- [ ] 5.3 MySQL connector jar → `hive/lib`
- [ ] 5.4 `hive-site.xml`
- [ ] 5.5 `schematool -dbType mysql -initSchema`
- [ ] 5.6 HDFS'te `/tmp` ve `/user/hive/warehouse`
- [ ] 5.7 Metastore, HiveServer2, `beeline` bağlantısı
- [ ] 5.8 Deneme tablosu, INSERT ve JOIN (MapReduce çalışmazsa Tez)

## Aşama 6 — NiFi pipeline (21 Aralık)
- [ ] 6.1 NiFi 2.13.0, Java 21 ayarı, ilk giriş şifresi
- [ ] 6.2 Ek NAR'lar (hadoop; gerekirse mongodb), MySQL JDBC jar
- [ ] 6.3 MySQL akışı: DBCPConnectionPool → ExecuteSQLRecord (emp, dept) → PutHDFS
- [ ] 6.4 MongoDB akışı: Mongo bağlantı servisi → GetMongo → PutHDFS
- [ ] 6.5 Converter: çıktı her satırda bir JSON nesnesi
- [ ] 6.6 Hedefler: `/user/nifi/big25/{emp,dept,expense}/`
- [ ] 6.7 Tekrar çalıştırmada veri çiftlenmemesi (Run Once, replace)
- [ ] 6.8 Flow definition'ı `nifi/` klasörüne export

## Aşama 7 — Hive tabloları (22 Aralık)
- [ ] 7.1 `CREATE DATABASE big25`
- [ ] 7.2 `emp`, `dept`, `expense`: JsonSerDe ile external tablolar
- [ ] 7.3 Satır sayıları 14 / 4 / 176, NULL kontrolü

## Aşama 8 — HiveQL analizleri (22 Aralık)
- [ ] 8.1 Kim (adıyla) food veya appliances için ne kadar harcadı?
- [ ] 8.2 Hangi departman en çok alışveriş yaptı? (adet ve tutar ayrı)
- [ ] 8.3 En çok harcayan kim?

Kontrol değerleri (CSV'den hesaplandı; `payment` satırın toplam tutarı kabul edildi):
- En çok alışveriş: SALES (72 kayıt, 59629.35)
- En çok harcayan: KING (31942.40)
- Food + Appliances toplamı: 145241.50

## Aşama 9 — Teslim (23 Aralık)
- [ ] 9.1 Sıfırdan uçtan uca deneme
- [ ] 9.2 Ekran görüntüleri, README, demo sırası
- [ ] 9.3 Derste gösterim öncesi IP ve security group güncelleme
- [ ] 9.4 Teslimden sonra EC2 makinelerini kapatma/silme
