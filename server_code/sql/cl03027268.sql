-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl03027268
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl03027268`
--

/*!40000 DROP DATABASE IF EXISTS `cl03027268`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl03027268` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl03027268`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussshicaixinxi`
--

DROP TABLE IF EXISTS `discussshicaixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussshicaixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='食材信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussshicaixinxi`
--

LOCK TABLES `discussshicaixinxi` WRITE;
/*!40000 ALTER TABLE `discussshicaixinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussshicaixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussyinshituijian`
--

DROP TABLE IF EXISTS `discussyinshituijian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussyinshituijian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='饮食推荐评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussyinshituijian`
--

LOCK TABLES `discussyinshituijian` WRITE;
/*!40000 ALTER TABLE `discussyinshituijian` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussyinshituijian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) DEFAULT NULL COMMENT '帖子标题',
  `content` longtext NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COMMENT '头像',
  `isdone` varchar(200) DEFAULT NULL COMMENT '状态',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='互动交流';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (31,'2024-04-12 02:21:23','帖子标题1','帖子内容1',0,'用户名1','file/forumAvatarurl1.jpg,file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg','开放',1),(32,'2024-04-12 02:21:23','帖子标题2','帖子内容2',0,'用户名2','file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg','开放',2),(33,'2024-04-12 02:21:23','帖子标题3','帖子内容3',0,'用户名3','file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg','开放',3),(34,'2024-04-12 02:21:23','帖子标题4','帖子内容4',0,'用户名4','file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg','开放',4),(35,'2024-04-12 02:21:23','帖子标题5','帖子内容5',0,'用户名5','file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg','开放',5),(36,'2024-04-12 02:21:23','帖子标题6','帖子内容6',0,'用户名6','file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg','开放',6);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `liuyanfankui`
--

DROP TABLE IF EXISTS `liuyanfankui`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `liuyanfankui` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `fankuibiaoti` varchar(200) NOT NULL COMMENT '反馈标题',
  `fankuineirong` longtext NOT NULL COMMENT '反馈内容',
  `fankuishijian` datetime DEFAULT NULL COMMENT '反馈时间',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='留言反馈';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `liuyanfankui`
--

LOCK TABLES `liuyanfankui` WRITE;
/*!40000 ALTER TABLE `liuyanfankui` DISABLE KEYS */;
INSERT INTO `liuyanfankui` VALUES (101,'2024-04-12 02:21:23','用户账号1','用户姓名1','反馈标题1','反馈内容1','2024-04-12 10:21:23',''),(102,'2024-04-12 02:21:23','用户账号2','用户姓名2','反馈标题2','反馈内容2','2024-04-12 10:21:23',''),(103,'2024-04-12 02:21:23','用户账号3','用户姓名3','反馈标题3','反馈内容3','2024-04-12 10:21:23',''),(104,'2024-04-12 02:21:23','用户账号4','用户姓名4','反馈标题4','反馈内容4','2024-04-12 10:21:23',''),(105,'2024-04-12 02:21:23','用户账号5','用户姓名5','反馈标题5','反馈内容5','2024-04-12 10:21:23',''),(106,'2024-04-12 02:21:23','用户账号6','用户姓名6','反馈标题6','反馈内容6','2024-04-12 10:21:23','');
/*!40000 ALTER TABLE `liuyanfankui` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-04-12 02:21:23','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common47\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common46\",\"menu\":\"管理员管理\",\"unicode\":\"&#xef3d;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user3\",\"menu\":\"用户管理\",\"unicode\":\"&#xef99;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"食材分类\",\"menuJump\":\"列表\",\"tableName\":\"shicaifenlei\"},{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"食材信息\",\"menuJump\":\"列表\",\"tableName\":\"shicaixinxi\"}],\"fontClass\":\"icon-common43\",\"menu\":\"食材信息管理\",\"unicode\":\"&#xef27;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"首页总数\",\"首页统计\"],\"menu\":\"饮食记录\",\"menuJump\":\"列表\",\"tableName\":\"yinshijilu\"}],\"fontClass\":\"icon-common38\",\"menu\":\"饮食记录管理\",\"unicode\":\"&#xeeb2;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\",\"查看评论\"],\"menu\":\"饮食推荐\",\"menuJump\":\"列表\",\"tableName\":\"yinshituijian\"}],\"fontClass\":\"icon-common21\",\"menu\":\"饮食推荐管理\",\"unicode\":\"&#xee03;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"留言反馈\",\"menuJump\":\"列表\",\"tableName\":\"liuyanfankui\"}],\"fontClass\":\"icon-common17\",\"menu\":\"留言反馈管理\",\"unicode\":\"&#xedfe;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"互动交流\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common22\",\"menu\":\"互动交流\",\"unicode\":\"&#xee04;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看评论\"],\"menu\":\"食材信息\",\"menuJump\":\"列表\",\"tableName\":\"shicaixinxi\"}],\"menu\":\"食材信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看评论\"],\"menu\":\"饮食推荐\",\"menuJump\":\"列表\",\"tableName\":\"yinshituijian\"}],\"menu\":\"饮食推荐管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"饮食记录\",\"menuJump\":\"列表\",\"tableName\":\"yinshijilu\"}],\"fontClass\":\"icon-common38\",\"menu\":\"饮食记录管理\",\"unicode\":\"&#xeeb2;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"饮食推荐\",\"menuJump\":\"列表\",\"tableName\":\"yinshituijian\"}],\"fontClass\":\"icon-common21\",\"menu\":\"饮食推荐管理\",\"unicode\":\"&#xee03;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"留言反馈\",\"menuJump\":\"列表\",\"tableName\":\"liuyanfankui\"}],\"fontClass\":\"icon-common17\",\"menu\":\"留言反馈管理\",\"unicode\":\"&#xedfe;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common37\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xeea4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common22\",\"menu\":\"互动交流\",\"unicode\":\"&#xee04;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看评论\"],\"menu\":\"食材信息\",\"menuJump\":\"列表\",\"tableName\":\"shicaixinxi\"}],\"menu\":\"食材信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看评论\"],\"menu\":\"饮食推荐\",\"menuJump\":\"列表\",\"tableName\":\"yinshituijian\"}],\"menu\":\"饮食推荐管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shicaifenlei`
--

DROP TABLE IF EXISTS `shicaifenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shicaifenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shicaifenlei` varchar(200) DEFAULT NULL COMMENT '食材分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='食材分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shicaifenlei`
--

LOCK TABLES `shicaifenlei` WRITE;
/*!40000 ALTER TABLE `shicaifenlei` DISABLE KEYS */;
INSERT INTO `shicaifenlei` VALUES (51,'2024-04-12 02:21:23','食材分类1'),(52,'2024-04-12 02:21:23','食材分类2'),(53,'2024-04-12 02:21:23','食材分类3'),(54,'2024-04-12 02:21:23','食材分类4'),(55,'2024-04-12 02:21:23','食材分类5'),(56,'2024-04-12 02:21:23','食材分类6');
/*!40000 ALTER TABLE `shicaifenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shicaixinxi`
--

DROP TABLE IF EXISTS `shicaixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shicaixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shicaitupian` longtext NOT NULL COMMENT '食材图片',
  `shicaimingcheng` varchar(200) NOT NULL COMMENT '食材名称',
  `shicaifenlei` varchar(200) DEFAULT NULL COMMENT '食材分类',
  `shicaixiangqing` longtext COMMENT '食材详情',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='食材信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shicaixinxi`
--

LOCK TABLES `shicaixinxi` WRITE;
/*!40000 ALTER TABLE `shicaixinxi` DISABLE KEYS */;
INSERT INTO `shicaixinxi` VALUES (61,'2024-04-12 02:21:23','file/shicaixinxiShicaitupian1.jpg,file/shicaixinxiShicaitupian2.jpg,file/shicaixinxiShicaitupian3.jpg','食材名称1','食材分类1','食材详情1',1),(62,'2024-04-12 02:21:23','file/shicaixinxiShicaitupian2.jpg,file/shicaixinxiShicaitupian3.jpg,file/shicaixinxiShicaitupian4.jpg','食材名称2','食材分类2','食材详情2',2),(63,'2024-04-12 02:21:23','file/shicaixinxiShicaitupian3.jpg,file/shicaixinxiShicaitupian4.jpg,file/shicaixinxiShicaitupian5.jpg','食材名称3','食材分类3','食材详情3',3),(64,'2024-04-12 02:21:23','file/shicaixinxiShicaitupian4.jpg,file/shicaixinxiShicaitupian5.jpg,file/shicaixinxiShicaitupian6.jpg','食材名称4','食材分类4','食材详情4',4),(65,'2024-04-12 02:21:23','file/shicaixinxiShicaitupian5.jpg,file/shicaixinxiShicaitupian6.jpg,file/shicaixinxiShicaitupian7.jpg','食材名称5','食材分类5','食材详情5',5),(66,'2024-04-12 02:21:23','file/shicaixinxiShicaitupian6.jpg,file/shicaixinxiShicaitupian7.jpg,file/shicaixinxiShicaitupian8.jpg','食材名称6','食材分类6','食材详情6',6);
/*!40000 ALTER TABLE `shicaixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','ctuobdgrmh1f6ph41ecxe5ck4svqi6ow','2024-04-12 02:32:24','2024-04-12 03:32:25'),(2,1712889139695,'11','yonghu','用户','2dc11q1a2q7fdu2ttxd3x8ohpv3w3cul','2024-04-12 02:32:36','2024-04-12 03:32:36');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-04-12 02:21:23','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yinshijilu`
--

DROP TABLE IF EXISTS `yinshijilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yinshijilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiluriqi` date DEFAULT NULL COMMENT '记录日期',
  `reliang` double DEFAULT NULL COMMENT '热量',
  `danbaizhi` double DEFAULT NULL COMMENT '蛋白质',
  `zhifang` double DEFAULT NULL COMMENT '脂肪',
  `yinshixiangqing` longtext COMMENT '饮食详情',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1712889184398 DEFAULT CHARSET=utf8 COMMENT='饮食记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yinshijilu`
--

LOCK TABLES `yinshijilu` WRITE;
/*!40000 ALTER TABLE `yinshijilu` DISABLE KEYS */;
INSERT INTO `yinshijilu` VALUES (81,'2024-04-12 02:21:23','2024-04-12',1,1,1,'饮食详情1','用户账号1','用户姓名1'),(82,'2024-04-12 02:21:23','2024-04-12',2,2,2,'饮食详情2','用户账号2','用户姓名2'),(83,'2024-04-12 02:21:23','2024-04-12',3,3,3,'饮食详情3','用户账号3','用户姓名3'),(84,'2024-04-12 02:21:23','2024-04-12',4,4,4,'饮食详情4','用户账号4','用户姓名4'),(85,'2024-04-12 02:21:23','2024-04-12',5,5,5,'饮食详情5','用户账号5','用户姓名5'),(86,'2024-04-12 02:21:23','2024-04-12',6,6,6,'饮食详情6','用户账号6','用户姓名6'),(1712889184397,'2024-04-12 02:33:03','2024-04-12',25,23,25,'<p>福娃额发恶妇问啊福娃额福娃恶妇哇哦</p>','11','李玉');
/*!40000 ALTER TABLE `yinshijilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yinshituijian`
--

DROP TABLE IF EXISTS `yinshituijian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yinshituijian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shiwutupian` longtext NOT NULL COMMENT '食物图片',
  `shiwumingcheng` varchar(200) NOT NULL COMMENT '食物名称',
  `shiwuleixing` varchar(200) NOT NULL COMMENT '食物类型',
  `kouwei` varchar(200) NOT NULL COMMENT '口味',
  `shiwuxiangqing` longtext COMMENT '食物详情',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='饮食推荐';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yinshituijian`
--

LOCK TABLES `yinshituijian` WRITE;
/*!40000 ALTER TABLE `yinshituijian` DISABLE KEYS */;
INSERT INTO `yinshituijian` VALUES (91,'2024-04-12 02:21:23','file/yinshituijianShiwutupian1.jpg,file/yinshituijianShiwutupian2.jpg,file/yinshituijianShiwutupian3.jpg','食物名称1','食物类型1','口味1','食物详情1',1,1,1,1,'是',''),(92,'2024-04-12 02:21:23','file/yinshituijianShiwutupian2.jpg,file/yinshituijianShiwutupian3.jpg,file/yinshituijianShiwutupian4.jpg','食物名称2','食物类型2','口味2','食物详情2',2,2,2,2,'是',''),(93,'2024-04-12 02:21:23','file/yinshituijianShiwutupian3.jpg,file/yinshituijianShiwutupian4.jpg,file/yinshituijianShiwutupian5.jpg','食物名称3','食物类型3','口味3','食物详情3',3,3,3,3,'是',''),(94,'2024-04-12 02:21:23','file/yinshituijianShiwutupian4.jpg,file/yinshituijianShiwutupian5.jpg,file/yinshituijianShiwutupian6.jpg','食物名称4','食物类型4','口味4','食物详情4',4,4,4,4,'是',''),(95,'2024-04-12 02:21:23','file/yinshituijianShiwutupian5.jpg,file/yinshituijianShiwutupian6.jpg,file/yinshituijianShiwutupian7.jpg','食物名称5','食物类型5','口味5','食物详情5',5,5,5,5,'是',''),(96,'2024-04-12 02:21:23','file/yinshituijianShiwutupian6.jpg,file/yinshituijianShiwutupian7.jpg,file/yinshituijianShiwutupian8.jpg','食物名称6','食物类型6','口味6','食物详情6',6,6,6,6,'是','');
/*!40000 ALTER TABLE `yinshituijian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `touxiang` longtext COMMENT '头像',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1712889139696 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (41,'2024-04-12 02:21:23','file/yonghuTouxiang1.jpg','用户账号1','123456','用户姓名1','男','19819881111'),(42,'2024-04-12 02:21:23','file/yonghuTouxiang2.jpg','用户账号2','123456','用户姓名2','男','19819881112'),(43,'2024-04-12 02:21:23','file/yonghuTouxiang3.jpg','用户账号3','123456','用户姓名3','男','19819881113'),(44,'2024-04-12 02:21:23','file/yonghuTouxiang4.jpg','用户账号4','123456','用户姓名4','男','19819881114'),(45,'2024-04-12 02:21:23','file/yonghuTouxiang5.jpg','用户账号5','123456','用户姓名5','男','19819881115'),(46,'2024-04-12 02:21:23','file/yonghuTouxiang6.jpg','用户账号6','123456','用户姓名6','男','19819881116'),(1712889139695,'2024-04-12 02:32:19','file/1712889131933.jpg','11','11','李玉','男','13121212121');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-12 17:07:30
