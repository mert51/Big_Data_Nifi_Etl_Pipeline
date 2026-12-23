# SWE 307 - Güncel aşama durumu

## Tamamlananlar

- [x] Aşama 0–5: Ortam, iki kaynak veritabanı, Hadoop ve Hive hazırlandı.
- [x] 6.1–6.6: NiFi akışları ve HDFS JSON çıktıları hazırlandı.
- [x] 6.7: Üç akış tekrar çalıştırıldı. Her dizinde tek dosya kaldı. Hive sayımları 14 / 4 / 176.
- [x] 6.8: nifi/NiFi_Flow.json kaydedildi.
- [x] 7.1–7.3: big25, emp, dept ve expense tabloları ve sayımlar doğrulandı.
- [x] 8.1: Food ve Appliances için çalışan bazında harcamalar hesaplandı.
- [x] 8.2: SALES 72 kayıt ve 139 ürün ile ilk sırada.
- [x] 8.3: KING toplam 31942.40 ile ilk sırada.
- [x] Üç analiz hive/02_analiz.sql dosyasından çalıştırıldı.
- [x] 9.2: README ve canlı demo rehberi hazırlandı. Bir NiFi görüntüsü kaydedildi.

## Bekleyen teslim kontrolleri

- [ ] 9.3 Ders öncesi canlı demo ve servis kontrolü.
- [ ] Teslim klasörü ve gerekiyorsa Git teslim sürümü kontrolü.
- [ ] 9.4 Teslim sonrası bulut kaynaklarının kullanımını kontrol et.

## Canlı demo

1. NiFi'de üç akışı göster.
2. HDFS dosyalarını listele.
3. Hive'da tabloları ve 14 / 4 / 176 sayımlarını göster.
4. hive/02_analiz.sql dosyasını çalıştır.
5. SALES ve KING sonuçlarını açıkla.

## Önceki plan ve oturum kayıtları

Aşağıdaki özgün planın tamamı korunmuştur. Eski takvim ve işaretler o dönemin durumunu gösterir. Güncel durum için yukarıdaki listeyi kullan.

# SWE 307 Proje 5: NiFi ile ETL — Proje Planı
Teslim: **24 Aralık 2026 Perşembe, derste**
Son güncelleme: 23 Aralık 2026 (Aşama 0–5, 6.0–6.6, 7, 8 tamam; sırada 6.7: MySQL bağlantı zaman aşımı)

## Mimari
- EC2-1 (Amazon Linux 2023): MongoDB, 27017 — `big25.expense`
- EC2-2 (Amazon Linux 2023): MySQL, 3306 — `big25.emp`, `big25.dept`
- Mac (yerel): NiFi → HDFS → Hive (`big25`), veriler JSON ("Converter" = NiFi'de kayıtların JSON'a çevrilmesi)
- Mac (yerel): Hive metastore için MySQL

## Sürümler
| Bileşen | Sürüm | Not |
|---|---|---|
| Java (Hadoop, Hive) | OpenJDK 11 (`hadoop-env.sh`); Zulu 8 yedek | Hive 4.0.1 resmî Java 8; Java 11 ile schematool geçti |
| Java (NiFi) | Zulu 21 | Yalnız NiFi terminalinde ayarlanır |
| Hadoop | 3.3.6 | Hive 4.0.1 ile uyumlu |
| Hive | 4.0.1 | W12 slaytındaki sürüm |
| NiFi | 2.13.0 | PutHDFS için hadoop NAR'ları ayrıca indirilecek |
| MongoDB | 8.0 | EC2-1, yum |
| MySQL | 8.4 LTS | EC2-2, yum |

## Takvim
- 23 Aralık (bugün): Aşama 7.2–7.3 ve 8 (Hive tabloları, analizler); akşam 6.7 çiftlenme testi, 6.8 export
- 24 Aralık sabah: 9.1 (uçtan uca deneme), 9.2–9.3; sonra demo

## Aşama 0 — Mac hazırlığı
- [x] 0.1 Çip, macOS, disk, RAM
- [x] 0.2 Homebrew
- [x] 0.3 Zulu 8 ve Zulu 21
- [x] 0.4 Proje `swe307-pro5`, `git init`
- [x] 0.5 Klasörler: `data/ ec2/ conf/ nifi/ hive/ docs/`
- [x] 0.6 CSV'leri indirme

## Aşama 1 — AWS
- [x] 1.1 Bölge (Frankfurt)
- [x] 1.2 `mongo-sg`: 22 (Instance Connect), 27017 (My IP)
- [x] 1.3 `mysql-sg`: 22 (Instance Connect), 3306 (My IP)
- [x] 1.4 EC2-1 ve EC2-2
- [x] 1.5 Instance Connect
- [x] 1.6 Public IP'leri HANDOFF.md'ye yazma

## Aşama 2 — EC2-2: MySQL
- [x] 2.1–2.7 (kurulum, `big25`, `nifi` kullanıcısı, `emp`/`dept`, CSV yükleme, 14/4 satır, Mac testi)

## Aşama 3 — EC2-1: MongoDB
- [x] 3.1–3.7 (kurulum, kullanıcılar, authorization, bindIp, CSV temizliği, `mongoimport`, 176 belge, Mac testi)

## Aşama 4 — Mac: Hadoop HDFS
- [x] 4.1 `ssh localhost` şifresiz
- [x] 4.2 Hadoop 3.3.6 kurulu (`/usr/local/hadoop`)
- [x] 4.3 Ayar dosyaları hazır
- [x] 4.4 Namenode formatlı; FORMAT ETME
- [x] 4.5 `start-dfs.sh`, `start-yarn.sh`, `jps`, http://localhost:9870

## Aşama 5 — Mac: Hive
- [x] 5.1 Yerel MySQL (Homebrew 26.7.0), `metastore` veritabanı, `hive` kullanıcısı
- [x] 5.2 Hive 4.0.1 → `~/hive-4.0.1`
- [x] 5.3 `mysql-connector-j-8.4.0.jar` → `hive/lib`
- [x] 5.4 `hive-env.sh`, `hive-site.xml`
- [x] 5.5 `schematool -dbType mysql -initSchema` (şema 4.0.0)
- [x] 5.6 HDFS klasörleri (21 Aralık: `jps` 5 servis, `/user/hive/warehouse` admin:supergroup drwxrwxr-x):
```bash
jps    # 5 servis görünmeli
hdfs dfs -mkdir -p /tmp /user/hive/warehouse
hdfs dfs -chmod -R 777 /tmp
hdfs dfs -chmod -R g+w /user/hive/warehouse
hdfs dfs -ls /user/hive
```
- [x] 5.7 (21 Aralık) `hive` → `!connect jdbc:hive2://` → `big25` veritabanı oluşturuldu
- [x] 5.8 (22 Aralık) MapReduce (yerel mod, Java 11) INSERT/COUNT çalıştı; JOIN yalnız `SET hive.auto.convert.join=false;` ile çalıştı
- [x] 5.9 (22 Aralık) `t1`/`t2` silindi (HDFS klasörleri de gitti), `hive-site.xml`'e `hive.auto.convert.join=false` eklendi (yedek `hive-site.xml.bak`), beeline'da `SET hive.auto.convert.join;` → false doğrulandı. **Aşama 5 TAMAM**

## Aşama 6 — NiFi pipeline
- [x] 6.0 Hazırlık (23 Aralık TAMAM; 6.0b SSH tüneli MongoDB için gerekli oldu, 6.4'e bak)
  - Bağlantı sorununun kökü: iki EC2 makinesi `Stopped` idi (23 Aralık 13:56). Start sonrası IP'ler değişti: EC2-2 (MySQL) `35.156.212.227`, EC2-1 (MongoDB) `35.157.181.29`. Teslime kadar durdurma
  - Ders: `nc -vz` `succeeded` tek başına kanıt değil (ağdaki bir cihaz bağlantıyı karşılayabiliyor); kanıt = MySQL karşılama mesajı: `nc -w 5 <EC2-2 IP> 3306 | head -c 120 | strings` (sürüm `8.4.13` görünmeli)
  - `mysql-sg` 3306 ve `mongo-sg` 27017: My IP (Mac dış IP'si 23 Aralık: 194.27.252.27); ağ değişirse iki grupta da güncelle
  - `img` eklendi, 14 satır doğrulandı
  - SSH tüneli: MySQL için gerekmedi, MongoDB için gerekli (6.4)
- [x] 6.1 NiFi 2.13.0 → `~/nifi-2.13.0` (Java 21, heap 512m/1g, kullanıcı `admin`, `https://localhost:8443/nifi` giriş başarılı)
- [x] 6.2 Ek dosyalar (22 Aralık; MongoDB NAR’ları pakette hazır)
  - `cd ~/nifi-2.13.0/lib && for a in nifi-hadoop-libraries-nar nifi-hadoop-nar; do curl -fLO https://repo1.maven.org/maven2/org/apache/nifi/$a/2.13.0/$a-2.13.0.nar; done`
  - `nifi-hadoop-nar` ve `nifi-hadoop-libraries-nar` (2.13.0) Maven Central'dan → `~/nifi-2.13.0/lib`, NiFi yeniden başlat (adları Maven Central'da doğrula)
  - `mysql-connector-j-8.4.0.jar` → `~/nifi-2.13.0/lib` veya ayrı klasör (hocanın dosya yolu yöntemi: `file:///...`)
  - MongoDB NAR'ı gelmiyorsa aynı yöntemle ekle
- [x] 6.3 MySQL akışı TAMAM (23 Aralık 14:55: `emp` 14 kayıt, KING `mgr` null, `hiredate` ISO, `sal` sayı; `dept` 4 kayıt `/user/nifi/big25/dept/dept.json`). Notlar: Önceki not: `emp` akışı ÇALIŞTI (ExecuteSQLRecord → UpdateAttribute → PutHDFS; `/user/nifi/big25/emp/emp.json` 1998 byte, satır başına bir JSON). Sorun: `hiredate` epoch ms string, `sal`/`comm` string (DECIMAL → string). Çözüm: SQL'de çevirmek:
  - `SELECT empno, ename, job, mgr, DATE_FORMAT(hiredate, '%Y-%m-%d') AS hiredate, CAST(sal AS DOUBLE) AS sal, CAST(comm AS DOUBLE) AS comm, deptno, img FROM emp`
  - Run Once; alt kutular işlemezse UpdateAttribute ve PutHDFS'e de Run Once. Beklenen: `"hiredate":"1980-12-17","sal":800.0,"comm":null`
  - `wc -l` 13 çıkması normal (son satırda satır sonu yok, 14 kayıt)
  - Sonra `dept` akışı (`SELECT * FROM dept`, `dept.json`, `/user/nifi/big25/dept`)
  - Bağlantı: `DBCPConnectionPool` (`jdbc:mysql://35.156.212.227:3306/big25`) ve `JsonRecordSetWriter` (Output Grouping One Line Per Object) Enabled
- [x] 6.4 MongoDB akışı TAMAM (23 Aralık ~16:00; tünel + `127.0.0.1:37017`; `expense.json` 22007 B, 175 satır). Önceki durum: kutular kuruldu ve geçerli (⚠ 0); `MongoDBControllerService`, `JsonTreeReader`, `JsonRecordSetWriter` Enabled; GetMongo ve `mongosh` bu ağdan 30 sn zaman aşımı veriyor (teşhis: HANDOFF.md "6.4 MongoDB teşhisi"; sunucu bağlantıyı kabul ediyor, istek görmüyor). ÇÖZÜM: 6.0b tüneli, sonra URI'yi `127.0.0.1:37017` yap
  - Akış: `MongoDBControllerService` → `GetMongo` (Database `big25`, Collection `expense`, Projection `{"_id":0}`, **Results Per FlowFile = 1000**, çünkü 1 olursa 176 dosya aynı ada `replace` ile yazılır, yalnız sonuncusu kalır; failure/original terminate) → `ConvertRecord` (JsonTreeReader [Infer Schema] → `JsonRecordSetWriter`, failure terminate) → `UpdateAttribute` (`filename`=`expense.json`) → `PutHDFS` (`/user/nifi/big25/expense`, replace, success/failure terminate)
  - Tünelli URI: `mongodb://nifi:<şifre>@127.0.0.1:37017/big25?authSource=big25` (şifreyi dosyaya yazma; özel karakter varsa URL-encode)
  - Kontrol: `hdfs dfs -cat /user/nifi/big25/expense/expense.json | head -3`, `| wc -l` (175); `dept.json` `wc -l` hâlâ 3 olmalı (ezilmedi); `count` ve `payment` sayı mı string mi bak
- [x] 6.5 (TAMAM, 23 Aralık: emp/dept ExecuteSQLRecord + JsonRecordSetWriter; expense ConvertRecord) Converter: ExecuteSQLRecord'da JsonRecordSetWriter; Mongo çıktısı dizi gelirse ConvertRecord (JsonTreeReader → JsonRecordSetWriter). Writer ayarı: Pretty Print false, Output Grouping "One Line Per Object" (Hive her satırda bir JSON nesnesi ister). `hiredate` tarih biçimi `yyyy-MM-dd`
- [x] 6.6 (TAMAM, 23 Aralık: üç dizin de HDFS'te) PutHDFS: Hadoop Configuration Resources `/usr/local/hadoop/etc/hadoop/core-site.xml,/usr/local/hadoop/etc/hadoop/hdfs-site.xml`; Directory `/user/nifi/big25/{emp,dept,expense}`; HDFS kullanıcısı Mac kullanıcısı `admin`
- [ ] 6.7 (ÖNCE yedek: `hdfs dfs -cp /user/nifi/big25 /user/nifi/big25_yedek`) Tekrar çalıştırmada çiftlenme yok: Conflict Resolution "replace", sabit dosya adı, işlemciler Run Once
  - [x] Yedek alındı (23 Aralık 20:31)
  - [ ] SG My IP → `88.230.176.180/32`; güncel EC2 IP'leriyle bağlantı testi (EC2-1 `3.75.238.188` tünel, EC2-2 `3.126.248.6` doğrudan)
- [ ] 6.8 Flow definition'ı `nifi/` klasörüne export (ÖNCE Mongo URI'sindeki şifreyi çıkar; export'u şifreli haliyle git'e/paylaşıma koyma), `hdfs dfs -ls -R /user/nifi/big25` ve `hdfs dfs -cat` ile kontrol

- [x] 6.0b SSH tüneli TAMAM (yalnız EC2-1 / MongoDB; 23 Aralık: tünel yöntemi seçildi, anahtar üretildi [Mac `~/.ssh/swe307`] ve EC2-1'e tanıtıldı; `mongo-sg` SSH 22 My IP kuralı kayıtlı; tünel AÇIK ve doğrulandı: `mongosh` 127.0.0.1:37017 → 176 [23 Aralık]; sırada NiFi URI'sini değiştirmek):
  - Mac: `ssh-keygen -t ed25519 -f ~/.ssh/swe307 -N ""` (varsa atla), `cat ~/.ssh/swe307.pub`
  - EC2-1 (Instance Connect): `echo '<pub satırı>' >> ~/.ssh/authorized_keys; chmod 600 ~/.ssh/authorized_keys`
  - `mongo-sg`: 22 için My IP kuralı ekle (Instance Connect prefix list kuralı kalsın)
  - Mac (açık kalacak terminal): `ssh -i ~/.ssh/swe307 -N -L 37017:127.0.0.1:27017 ec2-user@35.157.181.29`
  - SSH testi (tünelden önce): `ssh -i ~/.ssh/swe307 -o ConnectTimeout=10 ec2-user@35.157.181.29 echo ssh-ok`; zaman aşımı olursa bu ağ 22'yi de kesiyor → hotspot yedeği
  - Test: `mongosh "mongodb://nifi@127.0.0.1:37017/big25?authSource=big25" --eval "db.expense.countDocuments()"` → 176
  - NiFi: `MongoDBControllerService` Disable → URI `mongodb://nifi:<şifre>@127.0.0.1:37017/big25?authSource=big25` → Enable → GetMongo Run Once

## Aşama 7 — Hive tabloları
- [x] 7.1 `CREATE DATABASE big25` (5.7'de yapıldı, 21 Aralık)
- [x] 7.2 (23 Aralık: `hive/01_tables.sql` yazıldı; çalıştırma: `hive` → `!connect jdbc:hive2://` (Enter, Enter) → `!run /Users/admin/Desktop/BIG_DATA/swe307-pro5/hive/01_tables.sql` → `!q`; `hive -f` ve bağımsız `beeline -u` çalışmadı) `emp`, `dept`, `expense`: JSON external tablolar (taslak, test edilecek; `STORED AS JSONFILE`, olmazsa JsonSerDe, o da olmazsa CSV)
```sql
CREATE DATABASE IF NOT EXISTS big25;
USE big25;
CREATE EXTERNAL TABLE emp (empno INT, ename STRING, job STRING, mgr INT, hiredate STRING, sal DOUBLE, comm DOUBLE, deptno INT, img STRING)
  STORED AS JSONFILE LOCATION '/user/nifi/big25/emp';
CREATE EXTERNAL TABLE dept (deptno INT, dname STRING, loc STRING)
  STORED AS JSONFILE LOCATION '/user/nifi/big25/dept';
CREATE EXTERNAL TABLE expense (empno INT, date_time STRING, description STRING, `type` STRING, `count` INT, payment DOUBLE)
  STORED AS JSONFILE LOCATION '/user/nifi/big25/expense';
```
- [x] 7.3 Satır sayıları 14 / 4 / 176, NULL kontrolü (KING `mgr`, boş `comm`), `SELECT type, COUNT(*) FROM expense GROUP BY type` ile gerçek `type` değerlerini gör (8.1'de "food" ve "appliances" yazımını buna göre kullan)

## Aşama 8 — HiveQL analizleri
- [x] 8.1 Kim (adıyla) food veya appliances için ne kadar harcadı? (`expense` + `emp`, JOIN)
- [x] 8.2 Hangi departman en çok alışveriş yaptı? (adet ve tutar ayrı; `expense` + `emp` + `dept`)
- [x] 8.3 En çok harcayan kim?

Kontrol değerleri (CSV'den hesaplandı; `payment` satırın toplam tutarı kabul edildi):
- En çok alışveriş: SALES (72 kayıt, 59629.35)
- En çok harcayan: KING (31942.40)
- Food + Appliances toplamı: 145241.50

## Aşama 9 — Teslim
- [ ] 9.1 Sıfırdan uçtan uca deneme (HDFS çıktı klasörlerini silip akışı yeniden çalıştırma)
- [ ] 9.2 Ekran görüntüleri, README, demo sırası
- [ ] 9.3 Derste gösterimden önce IP ve security group güncelleme; Mac'te MySQL, HDFS, YARN, NiFi açık mı kontrol
- [ ] 9.4 Teslimden sonra EC2 makinelerini kapatma/silme

## 23 Aralık — Hive bağlantısı doğrulandı
- !connect jdbc:hive2:// başarılı.
- SHOW DATABASES sonucu: big25 ve default.
- Sıradaki işlem: 01_tables.sql çalıştırmak ve SHOW TABLES ile doğrulamak.
- 7.2 ve 7.3 henüz tamamlandı olarak işaretlenmedi.

## 23 Aralık — 7.2 tamamlandı
- Hive bağlantısı başarılı.
- 01_tables.sql çalıştırıldı.
- SHOW TABLES: dept, emp, expense.
- expense kategorileri: Appliances 41, Entertainment 25, Food 93, Hardware 17.
- Kategori toplamı 176.
- Sırada 7.3 kayıt sayısı ve NULL kontrolü.

## 23 Aralık — 7.3 kayıt sayıları doğrulandı
- emp COUNT = 14
- dept COUNT = 4
- expense COUNT = 176
- KING için mgr ve comm NULL kontrolü bekleniyor.

## 23 Aralık — 7.3 tamamlandı
- emp = 14, dept = 4, expense = 176 doğrulandı.
- KING: mgr ve comm NULL.
- Sırada 8.1 Food ve Appliances harcamalarının JOIN analizi var.

## 23 Aralık — 8.1 tamamlandı
- Food ve Appliances JOIN sorgusu başarılı.
- 26 satır döndü.
- DOUBLE kaynaklı ondalık gösterim farkları görüldü.
- Sırada 8.2 departman analizi var.

## 23 Aralık — 8.2 tamamlandı
- Departman JOIN analizi başarılı.
- SALES: 72 kayıt, 139 ürün, 59629.35 harcama.
- RESEARCH: 59 kayıt, 117 ürün, 45681.30 harcama.
- ACCOUNTING: 45 kayıt, 86 ürün, 49665.85 harcama.
- En çok alışveriş kaydı SALES departmanında.
- Sırada 8.3: en çok harcayan kişi sorgusu.

## Aşama 8 tamamlandı
- 8.1 Food ve Appliances JOIN başarılı, 26 satır.
- 8.2 SALES en çok alışveriş kaydına sahip, 72 kayıt.
- 8.3 KING en çok harcayan kişi, 31942.40.
- Sırada 6.7 NiFi tekrar çalıştırma testi.

## Oturum sonu — 23 Aralık
- Tahmini ilerleme %85–90.
- Hive 7.2–7.3 doğrulandı: emp 14, dept 4, expense 176.
- 8.1 Food/Appliances JOIN başarılı.
- 8.2 SALES 72 kayıt ile ilk sırada.
- 8.3 KING 31942.40 ile en çok harcayan kişi.
- HDFS üç JSON dosyası mevcut.
- 6.7 tekrar testi yapılmadı.
- 6.8 export ve teslim hazırlığı bekliyor.
- Sonraki oturumda servisleri başlatıp 6.7'den devam edilecek.

## Oturum sonu — SSH tüneli
- MongoDB SSH tüneli kapalı. Terminalde bağlantı zaman aşımı görüldü.
- NiFi MongoDB akışı tekrar çalıştırılmadan önce tünel yeniden açılmalı.
- 6.7 tekrar çalıştırma testi henüz yapılmadı.
- Sonraki oturumda EC2 ve yerel servislerin durumunu kontrol ederek devam edilecek.

## Yeni oturum — NiFi açıldı
- NiFi uygulaması başarıyla başladı.
- Logda 10 işlemci ve 4 controller service yüklendi.
- Yerel MySQL başlatıldı.
- HDFS ve YARN çalışıyor, üç JSON dosyası mevcut.
- MongoDB bağlantısı henüz doğrulanmadı. Önceki SSH tüneli kapalıydı.
- Hive ve EC2 kontrolleri bekleniyor.
- 6.7 tekrar testi henüz yapılmadı.

## Yeni oturum — Hive doğrulandı
- HDFS ve YARN çalışıyor.
- HDFS üzerinde üç JSON dosyası mevcut.
- NiFi uygulaması başladı.
- Hive SHOW TABLES sonucu: dept, emp, expense.
- 6.7 tekrar çalıştırma testi bekliyor.
- EC2 ve MongoDB bağlantısının güncel durumu henüz doğrulanmadı.

## Yeni oturum — 6.7 hazırlığı
- Kullanıcı NiFi arayüzünün ve iki EC2 instance'ının aktif olduğunu doğruladı.
- HDFS, YARN ve Hive tabloları kontrol edildi.
- 6.7 için emp ve dept tekrar testi başlatılacak.
- MongoDB bağlantısı ve expense tekrar testi henüz doğrulanmadı.

## Teslim hazırlığı — Analiz SQL dosyası
- hive/02_analiz.sql oluşturuldu.
- Üç HiveQL analizi dosyaya kaydedildi.
- Önceki doğrulanmış sonuçlar SALES 72 kayıt ve KING 31942.40.
- NiFi MySQL bağlantısındaki zaman aşımı henüz çözülmedi.
- 6.7 tekrar testi ve 6.8 flow export bekliyor.

## Analiz dosyası kaydedildi
- hive/02_analiz.sql oluşturuldu.
- Üç HiveQL sorgusu dosyaya kaydedildi.
- Dosyanın varlığı ls ile doğrulandı.
- Dosyadan toplu çalıştırma kontrol edilecek.
- NiFi MySQL bağlantısında zaman aşımı devam ediyor.

## Güncel oturum sonu — 6.7 beklemede

### Tamamlananlar
- HDFS ve YARN yeniden başlatıldı, servisler doğrulandı.
- NiFi başarıyla açıldı. 10 işlemci ve 4 controller service yüklendi.
- Yerel MySQL başlatıldı.
- HDFS üzerinde emp.json, dept.json ve expense.json mevcut.
- Hive tabloları doğrulandı.
- Hive kayıt sayıları: emp 14, dept 4, expense 176 (önceki doğrulama).
- hive/02_analiz.sql oluşturuldu ve Hive üzerinden çalıştırıldı.
- Üç analiz aşaması SUCCESS ile tamamlandı.
- En çok alışveriş kaydı SALES departmanında, 72 kayıt.
- En çok harcayan KING, toplam 31942.40.
- MySQL ve MongoDB EC2 instance'larının Running olduğu belirtildi.

### Açık sorun
- NiFi ExecuteSQLRecord MySQL bağlantısında zaman aşımı veriyor.
- Hata: Communications link failure / Operation timed out.
- MySQL EC2 ve MySQL hizmetinin çalıştığı belirtildi.
- MySQL public IP değişti. NiFi bağlantı adresi güncellendiği belirtildi.
- Kesin hata nedeni henüz belirlenmedi.
- emp ve dept tekrar aktarımı doğrulanamadı.
- MongoDB için önceki SSH tüneli kapalıydı.
- expense tekrar aktarımı henüz doğrulanmadı.

### Kalan işler
- [ ] 6.7: MySQL bağlantısının çalıştığını doğrula.
- [ ] 6.7: emp ve dept akışlarını tekrar çalıştır.
- [ ] 6.7: MongoDB erişimini ve expense tekrar aktarımını doğrula.
- [ ] 6.7: Her HDFS klasöründe tek dosya kaldığını ve kayıt sayılarını doğrula.
- [ ] 6.8: NiFi flow export kaydet.
- [ ] 9.2: README ve ekran görüntülerini tamamla.
- [ ] 9.3: Teslim öncesi demo kontrolü yap.
- [ ] 9.4: Teslim sonrası AWS kaynaklarını kontrol et.

### Sonraki oturum
- Başlangıç noktası 6.7.
- Mevcut Hive tablolarını yeniden oluşturmak gerekmiyor.
- Analizleri yeniden yazmak gerekmiyor.
- MySQL bağlantısı çalışmadan aynı Run Once işlemini tekrarlama.

## 6.7 — emp yeniden yazıldı
- emp.json HDFS üzerinde 20:44 itibarıyla güncellendi.
- emp klasöründe tek JSON dosyası var, boyutu 1916 byte.
- dept ve expense tekrar testleri bekliyor.
- 6.7 henüz tamamlanmadı.

## 6.7 — Üç akış yeniden yazıldı
- emp.json: 20:44, 1916 byte.
- dept.json: 20:46, 195 byte.
- expense.json: 20:49, 22007 byte.
- Her HDFS klasöründe tek JSON dosyası var.
- Son Hive COUNT kontrolü bekleniyor.

## 6.8 TAMAMLANDI — NiFi export
- NiFi_Flow.json, With external services seçeneğiyle indirildi.
- Dosya nifi/ klasörüne kaydedildi.
- Dosya boyutu 51 KB olarak doğrulandı.
- 6.7 tekrar testi ve Hive sayımları başarılı.
- Sırada Aşama 9: README, ekran görüntüleri ve teslim kontrolü.

## Aşama 9 — README hazır
- README.md proje klasörüne eklendi.
- 6.7 tekrar testi başarılı.
- 6.8 NiFi flow export kaydedildi.
- Ekran görüntüleri docs/screenshots altında hazırlanacak.
- Son demo ve teslim kontrolü bekliyor.
