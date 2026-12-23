CREATE DATABASE IF NOT EXISTS big25;
USE big25;

DROP TABLE IF EXISTS emp;
DROP TABLE IF EXISTS dept;
DROP TABLE IF EXISTS expense;

CREATE EXTERNAL TABLE emp (
  empno INT, ename STRING, job STRING, mgr INT, hiredate STRING,
  sal DOUBLE, comm DOUBLE, deptno INT, img STRING)
STORED AS JSONFILE LOCATION '/user/nifi/big25/emp';

CREATE EXTERNAL TABLE dept (
  deptno INT, dname STRING, loc STRING)
STORED AS JSONFILE LOCATION '/user/nifi/big25/dept';

CREATE EXTERNAL TABLE expense (
  empno INT, date_time STRING, description STRING,
  `type` STRING, `count` INT, payment DOUBLE)
STORED AS JSONFILE LOCATION '/user/nifi/big25/expense';

SHOW TABLES;
SELECT COUNT(*) FROM emp;
SELECT COUNT(*) FROM dept;
SELECT COUNT(*) FROM expense;
SELECT empno, ename, mgr, comm FROM emp WHERE ename = 'KING';
SELECT `type`, COUNT(*) FROM expense GROUP BY `type`;
