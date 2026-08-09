---
title: MySQL数据库主从数据对比及修复
date: 2019-07-10 15:21:32
tags: [linux,Mysql,Database]
categories: [系统运维,Database]
comments: false # 设置 false 禁止评论
---
# MySQL数据库主从数据对比及修复


MySQL主从数据不一致是比较常见的情况，如何对比，如何修复是DBA必知必会的一项熟练的技能。

**1、工具安装**

使用percona-Toolkit进行数据对比，因此先进行此工具的安装

官方地址：

https://www.percona.com/downloads/percona-toolkit

安装依赖包

yum install -y perl\-DBI  perl\-DBD-MySQL   perl\-Time-HiRes  perl\-IO-Socket-SSL perl\-TermReadKey

安装工具

```
rpm  -ivh  percona-toolkit-3.0.4-1.el6.x86_64.rpm
```

**2\. 数据对比**  

数据对比工具使用pt-table-checksum 进行主从数据对比，可以参考如下命令

pt-table-checksum  --host=127.0.0.1\--port 3306 --databases=test1 -uroot -ppass   --no-check-binlog-format

  

对比过程如下：

[root@mysql1 ~]# pt-table-checksum  --host=127.0.0.1 --port 3346 --databases=test1 -uroot -ppass   --no-check-binlog-format
Diffs cannot be detected because no slaves were found.  Please read the --recursion-method documentation for information.
# A software update is available:
            TS ERRORS  DIFFS     ROWS  CHUNKS SKIPPED    TIME TABLE
08-19T00:05:20      0      0     9759       4       0   0.742 test1.COST_RISKFREE
08-19T00:05:20      0      0    17862       1       0   0.349 test1.FFUT_QUOTATION
08-19T00:05:27      0      0   461012      12       0   6.714 test1.STK_MKT_QUOTATION
08-19T00:05:27      0      0       20       1       0   0.177 test1.e
08-19T00:05:27      0      0        1       1       0   0.171 test1.heartbeat
08-19T00:05:28      0      0        1       1       0   0.175 test1.test_int
You have new mail in /var/spool/mail/root
字段说明：  

TS            ：完成检查的时间。  
ERRORS        ：检查时候发生错误和警告的数量。  
DIFFS         ：0表示一致，1表示不一致。当指定\--no-replicate-check时，会一直为0，当指定--replicate-check-only会显示不同的信息。  
ROWS          ：表的行数。  
CHUNKS        ：被划分到表中的块的数目。  
SKIPPED       ：由于错误或警告或过大，则跳过块的数目。  
TIME          ：执行的时间。  
TABLE         ：被检查的表名

如出现DIFFS不为0 的情况，即对应表主从数据不一致

**3\. 数据修复**

如果出现主从数据不一致的情况，则需要进行数据修复，修复的方式通常是通过主库的数据修复从库。修复时使用pt-table-sync工具进行处理，案例如下：

pt-table-sync --execute  --databases=test1  --tables=COST\_RISKFREE   --replicate percona.checksums --sync\-to-master  h=106.14.184.46,u=root,p=123456  
\# TableChecksum:4998 5214 SELECT db, tbl, CONCAT(db, '.', tbl) AS \`table\`, chunk, chunk\_index, lower\_boundary, upper\_boundary, COALESCE(this\_cnt-master\_cnt, 0) AS cnt\_diff, COALESCE(this\_crc <> master\_crc OR ISNULL(master\_crc) <> ISNULL(this\_crc), 0) AS crc\_diff, this\_cnt, master\_cnt, this\_crc, master\_crc FROM percona.checksums WHERE master\_cnt <> this\_cnt OR master\_crc <> this\_crc OR ISNULL(master\_crc) <> ISNULL(this\_crc)  
\# TableChecksum:4998 5214 SELECT db, tbl, CONCAT(db, '.', tbl) AS \`table\`, chunk, chunk\_index, lower\_boundary, upper\_boundary, COALESCE(this\_cnt-master\_cnt, 0) AS cnt\_diff, COALESCE(this\_crc <> master\_crc OR ISNULL(master\_crc) <> ISNULL(this\_crc), 0) AS crc\_diff, this\_cnt, master\_cnt, this\_crc, master\_crc FROM percona.checksums WHERE master\_cnt <> this\_cnt OR master\_crc <> this\_crc OR ISNULL(master\_crc) <> ISNULL(this\_crc)  
\# SchemaIterator:7923 5214 Table heartbeat is not in --tables list, ignoring  
\# pt\_table\_sync:10262 5214 No checksum differences  
\# pt\_table\_sync:11128 5214 Disconnected dbh DBI::db=HASH(0x2c229e0)  
\# pt\_table\_sync:11128 5214 Disconnected dbh DBI::db=HASH(0x25c18e0)  
\# pt\_table\_sync:11128 5214 Disconnected dbh DBI::db=HASH(0x25c1e80)  
\# pt\_table\_sync:11128 5214 Disconnected dbh DBI::db=HASH(0x25c1610)

完成后，可以再次进行检测是否修复完毕。
