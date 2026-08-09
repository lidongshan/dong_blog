---
title: MySQL字段内容拆分及合并
date: 2019-07-10 15:21:32
tags: [linux,Mysql,Database]
categories: [系统运维,Database]
comments: false # 设置 false 禁止评论
---

# note


**1\. 创建测试表及数据**

```

-- 创建一张tb_stu表，
CREATE TABLE tb_user(
id INT PRIMARY KEY AUTO_INCREMENT,
NAME VARCHAR(10) COMMENT '人名',
c_no VARCHAR(64) COMMENT '持剑ID，以逗号分隔'
);
INSERT INTO tb_user(NAME,c_no) VALUES('蘧伯玉','1,3,5,7');
INSERT INTO tb_user(NAME,c_no) VALUES('高渐离','1,2,4,8,5');
INSERT INTO tb_user(NAME,c_no) VALUES('樗里疾','2,9');
INSERT INTO tb_user(NAME,c_no) VALUES('澹台灭明','1,2');
INSERT INTO tb_user(NAME,c_no) VALUES('钟子期','1,2,6,8,7,3,5');
INSERT INTO tb_user(NAME,c_no) VALUES('柳下惠','2,4,3,5');
INSERT INTO tb_user(NAME,c_no) VALUES('百里奚','1,9');
INSERT INTO tb_user(NAME,c_no) VALUES('阚止','1,6,7');
INSERT INTO tb_user(NAME,c_no) VALUES('霍去病','1,8,5');
INSERT INTO tb_user(NAME,c_no) VALUES('慕容白曜','1,2,3,4,5,7');
INSERT INTO tb_user(NAME,c_no) VALUES('鱼幼薇','7,8,9');
INSERT INTO tb_user(NAME,c_no) VALUES('宋玉','6,5');
```

```

-- 创建一张剑名
create table tb_sword(
id int primary key AUTO_INCREMENT,
c_name varchar(4)) comment '剑名';

insert into  tb_sword(c_name)values('轩辕');
insert into  tb_sword(c_name)values('湛卢');
insert into  tb_sword(c_name)values('赤霄');
insert into  tb_sword(c_name)values('太阿');
insert into  tb_sword(c_name)values('七星龙渊');
insert into  tb_sword(c_name)values('干将');
insert into  tb_sword(c_name)values('莫邪');
insert into  tb_sword(c_name)values('鱼肠');
insert into  tb_sword(c_name)values('纯钧');
```

  

两张表内容如下：   

**tb\_user**

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/389554256780215.png)

  

**tb\_sword**  

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/386522918057032.png)

**2.  数据拆分及合并**

**需求**： 使用一条SQL获得tb\_user表中每个人持有的剑名（剑名用“|”分隔），即得到如下结果

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/383504683582861.png)

**拆解需求：**  

1） 先将tb\_user表中的c\_no按逗号拆分  

2）将拆分后c\_no中的各个id与tb\_sword中的id关联，获取剑名

3)  最后将每一个user对应的剑名合并成一个字段

分段SQL如下：

**步骤1：**

每一个user的c\_no按逗号拆分为对应的c\_id，此方法需借助于mysql.help\_topic表

```

SELECT a.id,a.name,a.c_no,
SUBSTRING_INDEX( SUBSTRING_INDEX( a.c_no, ',', b.help_topic_id + 1 ), ',',- 1 ) c_id
FROM tb_user a
JOIN mysql.help_topic b ON b.help_topic_id < ( LENGTH( a.c_no ) - LENGTH( REPLACE ( a.c_no, ',', '' ) ) + 1 )
ORDER BY a.id
```

结果如下：

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/379484567816989.png)

**步骤2：关联获取每个id对应的剑名**

```

SELECT a2.id,a2.name,a2.c_no,a2.c_id,b2.c_name 
FROM (SELECT a.id,a.name,a.c_no,
SUBSTRING_INDEX( SUBSTRING_INDEX( a.c_no, ',', b.help_topic_id + 1 ), ',',- 1 ) c_id
FROM tb_user a
JOIN mysql.help_topic b ON b.help_topic_id < ( LENGTH( a.c_no ) - LENGTH( REPLACE ( a.c_no, ',', '' ) ) + 1 )
ORDER BY a.id) a2,   -- a2表即步骤1中拆分的结果
tb_sword b2
WHERE a2.c_id =b2.id  -- 关联，相当于inner join（或者join）
```

结果如下  

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/376453603847081.png)

**步骤3：**  

将每个人的剑名合并为1个字段显示，并用"|" 符合合并  

```

SELECT a2.id,a2.name,a2.c_no,  
GROUP_CONCAT(b2.c_name SEPARATOR '|' ) sword_name  
-- SEPARATOR 指定分隔富，不加默认为逗号分隔
FROM (SELECT a.id,a.name,a.c_no,
SUBSTRING_INDEX( SUBSTRING_INDEX( a.c_no, ',', b.help_topic_id + 1 ), ',',- 1 ) c_id
FROM tb_user a
JOIN mysql.help_topic b ON b.help_topic_id < ( LENGTH( a.c_no ) - LENGTH( REPLACE ( a.c_no, ',', '' ) ) + 1 )
ORDER BY a.id) a2,tb_sword b2
WHERE a2.c_id =b2.id
GROUP BY a2.id
```

结果如下：

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/373433016228677.png)

实现需求  

  

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/370413030319222.png)

往期精彩回顾

1. [MySQL高可用之MHA集群部署](http://mp.weixin.qq.com/s?__biz=MzIxMzYxMjk2MQ==&mid=2247484084&idx=1&sn=45a157c10972cbde7788ccbd2f37a2ff&chksm=97b5627aa0c2eb6cc3db070230cb38fa3a075aeb86cbdd4ef2d1e9bd8fd4f1e2d9ea735317bd&scene=21#wechat_redirect)

# 2. [mysql8.0新增用户及加密规则修改的那些事](http://mp.weixin.qq.com/s?__biz=MzIxMzYxMjk2MQ==&mid=2247483672&idx=1&sn=f86d339d8c871d9087a70b4518f5e305&chksm=97b561d6a0c2e8c0d9e313ae88c3d0970d6620e378a26c9785a962a4f689029297626996757c&scene=21#wechat_redirect)

# 3.  比hive快10倍的大数据查询利器-- presto

[4\.  监控利器出鞘：Prometheus+Grafana监控MySQL、Redis数据库](http://mp.weixin.qq.com/s?__biz=MzIxMzYxMjk2MQ==&mid=2247483770&idx=1&sn=997833e9868ff44bd475ab49db20a136&chksm=97b561b4a0c2e8a2dc8bf4059cd2b3f57adb848f8f5ab08dabb128221faf40067c1ad866653f&scene=21#wechat_redirect)

5.  PostgreSQL主从复制--物理复制

6.  MySQL传统点位复制在线转为GTID模式复制  

7[.  MySQL敏感数据加密及解密](http://mp.weixin.qq.com/s?__biz=MzIxMzYxMjk2MQ==&mid=2247483933&idx=1&sn=98b9e7e39ca47ca8565fe09ca60f4bc3&chksm=97b562d3a0c2ebc5b72687d66bbb1f147b9ba899130db73c341f656cbd659a8c274869b509d6&scene=21#wechat_redirect)

8[.  MySQL数据备份及还原（一）](http://mp.weixin.qq.com/s?__biz=MzIxMzYxMjk2MQ==&mid=2247483939&idx=1&sn=073125f1ed17465cfcd471f81937988e&chksm=97b562eda0c2ebfbf7e9271eebcca0f3ff319656179840370b2c089ccadb80fbfc0001e11991&scene=21#wechat_redirect)

9[.  MySQL数据备份及还原（二）](http://mp.weixin.qq.com/s?__biz=MzIxMzYxMjk2MQ==&mid=2247483944&idx=1&sn=eb134e16e4b8cd1a5655d6168f535172&chksm=97b562e6a0c2ebf0d26679a44b834027ba942fa747805b289dd8bf9edcb02317018e36012a7b&scene=21#wechat_redirect)
