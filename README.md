# Güncel teslim notu

Ana ETL, 6.7 tekrar aktarım testi, 6.8 flow export ve üç HiveQL analizi tamamlandı. Önceki doğrulamada kayıt sayıları 14 / 4 / 176 idi. SALES 72 alışveriş kaydıyla, KING 31942.40 toplam harcamayla ilk sıradaydı.

## Güncel teslim kontrol listesi

- [x] Kaynak CSV dosyaları mevcut.
- [x] NiFi flow tanımı nifi/NiFi_Flow.json içinde.
- [x] Hive tablo ve analiz SQL dosyaları hazır.
- [x] Tekrar aktarım ve Hive sayımları doğrulandı.
- [x] Canlı demo rehberi Sunum_Dosyasi.pdf içinde.
- [x] NiFi görüntüsü docs/screenshots/ altında.
- [ ] Ders öncesi canlı demo kontrolü.
- [ ] Teslim edilecek dosyaların son kontrolü.
- [ ] Teslim sonrası bulut kaynaklarının kullanım kontrolü.

Demo terminal ve NiFi arayüzü üzerinden yapılacak. Ek ekran görüntüleri bu demo planında zorunlu değil.

## Proje rehberi

# SWE 307 – Project 5

## Overview

An ETL project using Apache NiFi, MySQL, MongoDB, Hadoop HDFS and Apache Hive.

## Architecture

- AWS EC2 hosts MySQL (`big25.emp`) and MongoDB (`big25.expense`) on separate instances.
- MySQL also provides `big25.dept`.
- NiFi extracts records and writes one JSON object per line to local HDFS.
- Hive reads the JSON files through external tables in the `big25` database.

## Project files

| File | Purpose |
|---|---|
| `hive/01_tables.sql` | Hive external table definitions |
| `hive/02_analiz.sql` | Three analytical queries |
| `nifi/NiFi_Flow.json` | NiFi flow definition |

## Local startup on macOS

Start the local MySQL metastore and Hadoop services.

```bash
brew services start mysql
start-dfs.sh
start-yarn.sh
jps
```

Expected Hadoop processes include NameNode, DataNode, SecondaryNameNode, ResourceManager and NodeManager. Preserve the existing NameNode storage.

Start NiFi using Java 21.

```bash
export JAVA_HOME=$(/usr/libexec/java_home -v 21)
~/nifi-2.13.0/bin/nifi.sh start
~/nifi-2.13.0/bin/nifi.sh status
```

Open [NiFi](https://localhost:8443/nifi). The source databases must be available for live extraction. Instance addresses may change after a restart.

## Hive

Start Hive in a separate terminal.

```bash
hive
```

In Beeline, connect to the embedded session.

```text
!connect jdbc:hive2://
```

Use the database and list its tables.

```sql
USE big25;
SHOW TABLES;
```

## Validate data

List the HDFS output files.

```bash
hdfs dfs -ls -R /user/nifi/big25
```

Expected files are `emp/emp.json`, `dept/dept.json` and `expense/expense.json` under `/user/nifi/big25`.

Run the following in Beeline.

```sql
SELECT COUNT(*) AS emp_count FROM emp;
SELECT COUNT(*) AS dept_count FROM dept;
SELECT COUNT(*) AS expense_count FROM expense;
```

| Table | Expected records |
|---|---:|
| emp | 14 |
| dept | 4 |
| expense | 176 |

## Run analytical queries

```text
!run /Users/admin/Desktop/BIG_DATA/swe307-pro5/hive/02_analiz.sql
```

The queries report spending by employee and category for Food and Appliances, purchase records by department, and the highest-spending employee.

## Verified results

- SALES had the most purchase records, 72.
- KING had the highest total spending, 31942.40.
- The repeat-run check produced one JSON file per table and Hive counts of 14, 4 and 176.
- All three analytical queries completed successfully.

## Demonstration

1. Show the NiFi flow and its three data sources.
2. Show the HDFS JSON files.
3. Show Hive tables and record counts.
4. Run the analytical SQL file and show the results.

## Submission checklist

- [ ] Capture screenshots of the NiFi flow, HDFS files, Hive counts and analysis results.
- [ ] Review the flow export for sensitive information before sharing.
- [ ] Verify the final demonstration and submission files.
