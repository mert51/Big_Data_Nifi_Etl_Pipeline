# SWE 307 - Güncel teslim durumu

**Ana ETL, tekrar aktarım testi, Hive tabloları ve üç analiz tamamlandı.**

## Son doğrulama

| Tablo | HDFS dosyası | Kayıt | Son yazım |
|---|---|---:|---|
| emp | /user/nifi/big25/emp/emp.json | 14 | 20:44 |
| dept | /user/nifi/big25/dept/dept.json | 4 | 20:46 |
| expense | /user/nifi/big25/expense/expense.json | 176 | 20:49 |

23 Aralık 2026 oturumunda üç dosya yeniden yazıldı. Her dizinde tek JSON dosyası kaldı ve Hive sayımları doğrulandı.

- 6.8: nifi/NiFi_Flow.json kaydedildi.
- Analiz dosyası hive/02_analiz.sql çalıştırıldı.
- Food ve Appliances JOIN sonucu 26 satır.
- SALES: 72 alışveriş kaydı, 139 ürün, 59629.35 toplam.
- KING: 31942.40 ile en yüksek toplam harcama.
- README ve Sunum_Dosyasi.pdf proje klasöründe.
- Canlı terminal demosu planlandı. NiFi ekran görüntüsü de kaydedildi.

## Kalan işler

1. Ders öncesi servislerin ve kaynak verilerin kullanılabilirliğini kontrol et.
2. HDFS dosyalarını, Hive sayımlarını ve analiz sonuçlarını canlı göster.
3. Proje klasöründeki teslim dosyalarının son kontrolünü yap.
4. Teslimden sonra bulut kaynaklarının kullanımını değerlendir.

## Önceki kayıtlar

Aşağıdaki özgün kayıtların tamamı korunmuştur. Eski IP adresleri, açık sorunlar ve bekleyen adımlar tarihsel durumu anlatır. Çelişki halinde yukarıdaki güncel durum geçerlidir.

# HANDOFF
Son güncelleme: 23 Aralık 2026 (Çarşamba, öğleden sonra). Teslim: 24 Aralık 2026 Perşembe, derste (YARIN)

## GÜNCEL DURUM (23 Aralık; aşağıdaki eski notlarla çelişirse bu geçerli)
- TAMAM: Aşama 0–5, 6.0–6.6, 7, 8
- AÇIK SORUN: NiFi ExecuteSQLRecord MySQL'e bağlanırken zaman aşımı (public IP değişti; neden henüz belirlenmedi)
- KALAN: 6.7 tekrar testi, 6.8 flow export, 9.2 README + ekran görüntüleri, 9.3 demo kontrolü
- ŞİMDİ: (1) HDFS verisini yedekle, (2) Mac dış IP'si ve iki EC2'nin güncel public IP'sini al, (3) bağlantı testi
- DİKKAT: yedek almadan HDFS çıktı klasörlerini silme
- 23 Aralık 20:31: yedek alındı (`/user/nifi/big25_yedek`: emp 1916 B, dept 195 B, expense 22007 B)
- Mac dış IP'si artık `88.230.176.180` → `mysql-sg` 3306 ve `mongo-sg` 27017 (ve tünel kullanılacaksa 22) güncellenecek; EC2 public IP'leri bekleniyor
- **GEÇERLİ IP'ler (23 Aralık akşam):** EC2-1 (Mongo) `3.75.238.188`, EC2-2 (MySQL) `3.126.248.6`. MongoDB SSH tüneliyle (`ssh -i ~/.ssh/swe307 -N -L 37017:127.0.0.1:27017 ec2-user@3.75.238.188`), MySQL doğrudan (`jdbc:mysql://3.126.248.6:3306/big25`). Eski IP'ler geçersiz; test bekleniyor

## Amaç ve mimari
- SWE 307 Proje 5 (asıl tanım: `pro5-26.pdf`; `pro-5.pdf` yalnızca Figür 1 şeması)
- EC2-1: MongoDB (`big25.expense`), EC2-2: MySQL (`big25.emp`, `big25.dept`)
- Mac (yerel): NiFi → HDFS → Hive `big25`, veriler JSON
- Ayrıntı: PROJE_PLANI.md, kurallar: AGENTS.md

## Durum özeti (23 Aralık)
- Aşama 0–5 TAMAM (Aşama 7.1 de bitti)
- Aşama 6: 6.0–6.3 TAMAM. `emp` (14 kayıt) ve `dept` (4 kayıt) NiFi ile HDFS'e JSON yazıldı (`hdfs dfs -ls -R /user/nifi/big25` → `emp/emp.json` 1916 B, `dept/dept.json` 195 B; `dept.json` `wc -l` = 3, yani 4 kayıt)
- 6.4 MongoDB akışı TAMAM (23 Aralık ~16:00): SSH tüneli + NiFi URI `127.0.0.1:37017` ile GetMongo → ConvertRecord → UpdateAttribute → PutHDFS çalıştı. `/user/nifi/big25/expense/expense.json` 22007 B, `wc -l` = 175 (176 kayıt), satır başına bir JSON: `{"empno":7521,"date_time":"2025-12-10T11:20:34.735836515","description":"Cinema","type":"Entertainment","count":2,"payment":80.0}`; `count` INT, `payment` sayı; `date_time` 9 haneli saniye kesirli metin (Hive'da STRING). `emp.json` 1916 B, `dept.json` 195 B sağlam. HDFS'te üç dosya hazır
- Kalan: 6.7 çiftlenme testi, 6.8 flow export (şifre temizliği), Aşama 7.2–7.3 (Hive tabloları), 8 (analizler), 9 (teslim)
- Takvim: 23 Aralık 6.3–6.8 + Aşama 7–8; 24 Aralık sabah 9.1–9.3, sonra demo

## Yapılanlar (özet)
- Aşama 0: Mac kontrolü, Homebrew, Zulu 8 (1.8.0_514) ve Zulu 21 (21.0.13.1), proje klasörü, git, CSV'ler
- Aşama 1: bölge Frankfurt (eu-central-1), `mongo-sg` ve `mysql-sg`, iki t3.small / 20 GB / AL2023 makine, Instance Connect
- Aşama 2 (EC2-2, i-0467c9afb815ca30d, özel IP 172.31.25.3): MySQL 8.4.13, `big25`, `nifi`@`%` (yalnız SELECT), `dept` 4 ve `emp` 14 satır (`img` sütunu 23 Aralık'ta eklendi)
- Aşama 3 (EC2-1, özel IP 172.31.25.212): MongoDB 8.0.40, `admin` (root) ve `nifi` (read, big25), authorization açık, `bindIp: 0.0.0.0`; `big25.expense` 176 belge (`mongoimport --drop`, expense.csv virgül sonrası boşluklar temizlendi); Mac'ten `nifi` ile `countDocuments()` = 176 (21 Aralık)
- Aşama 4: `ssh localhost` şifresiz; Hadoop 3.3.6 zaten kurulu (Proje 2); HDFS+YARN çalıştı (NameNode, DataNode, SecondaryNameNode, ResourceManager, NodeManager); `hdfs dfs -ls /` → `/images` (Proje 2'den, SİLME)
- Aşama 5: Homebrew MySQL 26.7.0 (`brew services start mysql`, root şifresiz), Hive 4.0.1 → `~/hive-4.0.1`, `lib/mysql-connector-j-8.4.0.jar`, `hive-env.sh` + `hive-site.xml` (MySQL metastore, engine `mr`, `mapreduce.framework.name=local`, `hive.exec.mode.local.auto=true`, `hive.metastore.uris` yok = gömülü), `schematool -initSchema` tamam, `-info` şema 4.0.0 (Java 11 + MySQL 26.7.0 ile çalıştı)

## Oturum notları (22–23 Aralık)
- Mac yeniden başlatılırsa: `brew services start mysql`, `start-dfs.sh`, `start-yarn.sh`; safe mode açılışta kısa süre ON kalır (OFF olunca yaz)
- Hive JOIN: `hive.auto.convert.join=false` `hive-site.xml`'de kalıcı (map join yerel görevi Java 11'de çöküyordu)
- NiFi (22 Aralık): 2.13.0 `~/nifi-2.13.0`, hadoop NAR'ları `lib/` içinde, heap 512m/1g, kullanıcı `admin`; MySQL jar `~/nifi-2.13.0/` içinde, dbcp ve mongodb NAR'ları pakette

## Araç tercihi (22 Aralık, hoca PDF analizi)
- Okunabilir metinde IntelliJ geçmiyor; hocanın zinciri: terminal (SSH/Instance Connect, mysql, mongo, hdfs, hive/beeline) + NiFi web arayüzü (https://localhost:8443/nifi). Görüntü içeren slayt sayfaları (W13-NiFi-Hive 7-9, 13-14, 16; W13-MySQL-AWS 2-5, 7) okunamıyor; bu kopyalarda yalnız metin var
- Biz: terminal + NiFi tarayıcı arayüzü ana yol. IntelliJ yardımcı: proje klasörü/git, `hive/*.sql` ve `ec2/*.sh` betikleri, gömülü terminal, MySQL için Database penceresi (EC2-2 3306), (Ultimate varsa) Big Data Tools ile HDFS gezme
- Hive için IntelliJ JDBC bağlantısı YAPILMAYACAK (gömülü modda HiveServer2 yok); betikler `hive` → `!connect jdbc:hive2://` → `!run <mutlak yol>.sql` ile çalıştırılır (`hive -f` ve bağımsız `beeline -u` bu kurulumda çalışmadı, 23 Aralık)

## Bağlantı sorunu (23 Aralık, ÇÖZÜLDÜ)
- Kök neden: EC2-1 (i-0042594ee85e418fe) ve EC2-2 (i-0467c9afb815ca30d) `Stopped` idi; ağ/VPN/proxy/hotspot teşhisleri (22–23 Aralık) ana neden değildi. Start sonrası MySQL karşılaması geldi
- Ders: `nc -vz` `succeeded` kanıt değil (kapalı port 3305 de `succeeded` verdi; ağdaki bir cihaz bağlantıyı karşılıyordu). Kanıt: `nc -w 5 <IP> 3306 | head -c 120 | strings` ile sürüm bilgisi
- Geçerli IP'ler (23 Aralık): EC2-2 MySQL `35.156.212.227:3306`; EC2-1 MongoDB `35.157.181.29:27017`. Eski IP'ler geçersiz. Makineleri teslime kadar DURDURMA
- Mac dış IP'si 23 Aralık: 194.27.252.27 (`mysql-sg` 3306 ve `mongo-sg` 27017 My IP). Ağ değişirse iki grupta da güncelle

## 6.4 MongoDB teşhisi (23 Aralık, ÇÖZÜLDÜ: SSH tüneli)
- Mac'ten `mongosh "mongodb://nifi@35.157.181.29:27017/big25?authSource=big25"` → `Server selection timed out after 30000 ms`; NiFi GetMongo aynı (bu yüzden NiFi ayarı sorun değil)
- Elenenler: `mongo-sg` 27017 kuralı doğru (`194.27.252.27/32`, kural kimliği var); EC2-1 Running, grup `mongo-sg`; `mongod` active (running), `0.0.0.0:27017` dinliyor; IP'ler doğru; MySQL aynı Mac ve aynı IP ile çalışıyor
- Kanıt (EC2-1 `/var/log/mongodb/mongod.log`): her ~20 sn'de `Connection accepted` `remote 194.27.252.27` (TCP el sıkışması ulaşıyor), ama o bağlantılarda istemci isteğine (client metadata/hello) ait satır yok
- Yorum (TAHMİN, kanıtlanmadı): Mac'in şu anki ağı (194.27.x.x, kampüs/kurum olabilir) MongoDB protokolü verisini kesiyor/süzüyor olabilir; MySQL protokolü geçiyor. 21 Aralık'ta evden (88.230.174.46) Mongo çalışmıştı
- Çözüm: SSH tüneli (PROJE_PLANI.md 6.0b). Tünel trafiği şifreli SSH içinde taşır. Yedek: telefon hotspot'u + My IP güncelleme (tünelsiz). Son çare: tünel de olmazsa derste canlı çekim yerine HDFS/Hive'ı önceden doldurmak
- NiFi `MongoDBControllerService` URI'sinde şifre görünür kalıyor (sensitive değil): flow export edilince şifre dosyada olur → export öncesi URI'den şifre çıkarılacak, `nifi/` export'u git'e şifreli haliyle eklenmeyecek

## Karar ve netleştirmeler
- VARIŞ NOKTASI: yerel Mac'teki Hadoop/HDFS/Hive (proje tanımı madde f, Figür 1, W13-NiFi-Hive "Your computer"). Kullanıcı "instance'ların HDFS'i" demişti; EC2'ler yalnız kaynak. Kullanıcıdan teyit bekleniyor; itiraz gelmezse yerelde devam
- Veri biçimi: JSON (hoca yardım dosyasında CSV + `fields terminated by ','` kullanıyor; bizde `description` alanında virgül olabileceği için JSON daha güvenli). Hive JSON okumazsa yedek: CSV
- Hoca Hive'ı gömülü modda açıyor (`hive` → `!connect jdbc:hive2://`); biz de aynı. Hive 4.0'da `hive` komutu beeline'ı açar
- Hoca HDFS'te `/user/hadoop/` kullanıyor; bizde HDFS kullanıcısı Mac kullanıcısı `admin`, hedef `/user/nifi/big25/...`
- NiFi → Hive'a doğrudan yazma YOK (NiFi 1.19.1 sonrası Hive işlemcileri yok, hocanın linkleri bunu gösteriyor); yöntem PutHDFS + Hive external tablo
- `img` kararı: ekle. MySQL'de `ALTER TABLE emp ADD img VARCHAR(32); UPDATE emp SET img = CONCAT(LOWER(ename), '.jpg');` (pro5-26.pdf'teki 14 değerin hepsi bu kalıba uyuyor; `local_infile` açmaya gerek yok)
- Analiz soruları (README madde g): "who spends how much for food or appliances", "which department made the most purchases", "who spent the most"
- Hadoop servisleri Java 11 ile çalışır (`hadoop-env.sh` satır 431 JAVA_HOME = openjdk@11); `.zshrc` JAVA_HOME = 17 yalnız kabuk için. Hive Java 11 ile schematool'u ve INSERT/COUNT(*) MapReduce işlerini geçti (21 Aralık). Java hatası çıkarsa `hadoop-env.sh` satır 431 yedeklenip Zulu 8'e çevrilir. `.zshrc` ve Proje 2 bozulmayacak
- NiFi için Java 21 yalnızca NiFi'yi başlatan terminalde ayarlanır (`export JAVA_HOME=$(/usr/libexec/java_home -v 21)`), `.zshrc` değişmez
- Çalışma kuralı: her cevapta HANDOFF.md ve PROJE_PLANI.md güncellenip dosya olarak verilir

## Sıradaki adım
1. 7.2: `hive/01_tables.sql` OLUŞTURULDU (proje klasöründe). `hive -f` ("No current connection") ve bağımsız `beeline -u jdbc:hive2://` (NoClassDefFound `EmbeddedThriftBinaryCLIService`) ÇALIŞMADI (23 Aralık). Çalışan yol: `hive` → `!connect jdbc:hive2://` (kullanıcı/şifre boş Enter) → `!run /Users/admin/Desktop/BIG_DATA/swe307-pro5/hive/01_tables.sql` → `!q`. Çıktı bekleniyor: `big25` içinde `emp`, `dept`, `expense` external JSON tabloları (`STORED AS JSONFILE`; olmazsa JsonSerDe, o da olmazsa CSV). `hive -f` çalışmazsa `hive` → `!connect jdbc:hive2://` ile yapıştır
2. 7.3: `COUNT(*)` 14 / 4 / 176; KING `mgr`/`comm` NULL; `SELECT type, COUNT(*) ... GROUP BY type` (food/appliances yazımı)
3. Aşama 8: üç analiz (`hive/02_analiz.sql`), sonuçlar kontrol değerleriyle karşılaştırılacak (SALES 72 / 59629.35, KING 31942.40, Food+Appliances 145241.50)
4. 6.7 çiftlenme: NiFi'de üç akışı tekrar Run Once, HDFS satır sayıları aynı mı (tünel gerekir); 6.8 flow export (Mongo URI'den şifreyi çıkar); 9: ekran görüntüleri, README
5. Tünel terminali (SSH) NiFi'den Mongo'ya tekrar çekim için açık kalmalı

## Doğrulama (22 Aralık)
- NiFi 2.13.0 resmî indirme sayfasında güncel sürüm (yayın: 26 Kasım 2026)

## Zaman ve ağ uyarıları
- Mac dış IP geçmişi: 194.27.250.72 (MySQL testi) → 88.230.174.46 (21 Aralık) → 193.140.252.59 (22 Aralık, kampüs/kurum ağı; 3306 ve 27017 zaman aşımı) → 46.106.59.104 (22 Aralık, telefon hotspot) → 194.27.252.27 (23 Aralık, bugünkü ağ; `mysql-sg` ve `mongo-sg` My IP şu an bu IP; MySQL buradan çalışıyor, MongoDB çalışmıyor)
- Derste farklı ağda olunacaksa `mongo-sg` ve `mysql-sg` My IP kuralları yeniden güncellenecek (9.3)
- Public IP stop/start'ta değişir: iki makine teslime kadar AÇIK kalacak (23 Aralık'ta `Stopped` oldukları için bağlantı kopmuştu); IP değişirse NiFi bağlantı ayarları ve `authorized_keys`/tünel komutu güncellenir
- Mac kapanır/yeniden başlarsa: `brew services start mysql`, `start-dfs.sh`, `start-yarn.sh` (Hive gömülü modda MySQL metastore'a ihtiyaç duyar)
- 8 GB RAM: NiFi `conf/bootstrap.conf` içinde heap `-Xms512m -Xmx1g` civarı verilecek

## Ortam bilgileri
- Proje klasörü: `~/Desktop/BIG_DATA/swe307-pro5`
- Mac: Apple Silicon (arm64), macOS 27.2.1, 8 GB RAM, 65 GB boş; Homebrew 7.0.19; ana makine adı `admin-MacBook-Air.local`
- Java: 21, 17, 11, 8 (`java_home` varsayılanı 21); `JAVA_TOOL_OPTIONS` ile dil en_US (kalsın)
- Hadoop: `/usr/local/hadoop` 3.3.6; `core-site.xml` `fs.defaultFS=hdfs://localhost:9000`; `hdfs-site.xml` replication 1, `~/hdfs/{namenode,datanode}`; namenode FORMATLI (FORMAT ETME)
- Mac MySQL 26.7.0 (Homebrew): `project3` (Proje 3'ten, dokunma) ve Hive `metastore` veritabanları
- EC2-1 public IP: 35.157.181.29 (23 Aralık); Mongo URI: `mongodb://nifi:<şifre>@35.157.181.29:27017/big25?authSource=big25`
- EC2-2: MySQL 8.4.13, servis `mysqld`, log `/var/log/mysqld.log`; public IP: 35.156.212.227 (23 Aralık); teslime kadar AÇIK bırakılacak
- NiFi: Mac'te kurulu ve çalışıyor (`~/nifi-2.13.0`)
- NiFi/Hive MySQL bağlantısı: driver `com.mysql.cj.jdbc.Driver`, jar `mysql-connector-j-8.4.0.jar` (hoca yardım dosyasında `mysql-connector-java-8.4.0.jar`); NiFi URL'si `jdbc:mysql://35.156.212.227:3306/big25`
- Şifreler dosyalara yazılmaz

## Referans belgeler
- `pro5-26.pdf`: asıl tanım, emp.csv tam metni (KING `mgr` = `\000`, boş `comm`, `img` sütunu), dept.csv; analiz soruları burada YOK
- `PRO5__Hive-NiFiHelp.txt`: hoca Hive açılışı, `swe307_26` örneği, NiFi veritabanı videosu https://www.youtube.com/watch?v=BTNL2vF6PJc, MySQL JDBC bilgileri
- W12 (Hive kurulumu), W13-MySQL-AWS (EC2'de MySQL, MongoDB "kendin yap"), W13-NiFi-Hive (NiFi 2.13.0, Java 21, `./bin/nifi.sh set-single-user-credentials`, `https://localhost:8443/nifi`; sayfa 7-9, 13-14, 16 okunamadı), W13 (Sqoop/Flume; gerekli değil)

## Açık riskler
- Mongo bağlantısı bu ağda çalışmıyor; tünel veya başka ağ gerekir. Tünel için `mongo-sg`'ye açılan SSH (22) My IP kuralı teslimden sonra kaldırılacak (9.4)
- Flow export'ta Mongo URI'sindeki şifre görünür; paylaşmadan/git'e eklemeden önce temizle
- JOIN'ler için `hive.auto.convert.join=false` şart (Java 11 + Hive 4.0.1'de map join yerel görevi çöküyor); yeni beeline oturumunda kalıcı ayar yoksa her oturumda `SET` ile ver
- Hive 4.0.1 resmî Java 8 ister, biz Java 11 ile çalışıyoruz; HiveQL (5.8) ve JSON tablo (7.2) denemesinde hata çıkarsa yukarıdaki yedek plan
- `STORED AS JSONFILE` çalışmazsa JsonSerDe, o da olmazsa CSV
- NiFi 2.x'te PutHDFS için hadoop NAR'ları ayrıca indirilecek
- NiFi şifresi en az 12 karakter
- MySQL 26.7 ile Hive 4.0.1 metastore uyumu schematool düzeyinde doğrulandı, sorgu düzeyinde 5.8'de görülecek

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
