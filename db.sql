/*
SQLyog Community v13.1.6 (64 bit)
MySQL - 5.7.9 : Database - collegelibrary
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`collegelibrary` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `collegelibrary`;

/*Table structure for table `auth_group` */

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `auth_group` */

insert  into `auth_group`(`id`,`name`) values 
(1,'admin'),
(2,'old student'),
(3,'librarian'),
(4,'current student');

/*Table structure for table `auth_group_permissions` */

DROP TABLE IF EXISTS `auth_group_permissions`;

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `auth_group_permissions` */

/*Table structure for table `auth_permission` */

DROP TABLE IF EXISTS `auth_permission`;

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=81 DEFAULT CHARSET=latin1;

/*Data for the table `auth_permission` */

insert  into `auth_permission`(`id`,`name`,`content_type_id`,`codename`) values 
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add book_ issue_table',7,'add_book_issue_table'),
(26,'Can change book_ issue_table',7,'change_book_issue_table'),
(27,'Can delete book_ issue_table',7,'delete_book_issue_table'),
(28,'Can view book_ issue_table',7,'view_book_issue_table'),
(29,'Can add books',8,'add_books'),
(30,'Can change books',8,'change_books'),
(31,'Can delete books',8,'delete_books'),
(32,'Can view books',8,'view_books'),
(33,'Can add librarian',9,'add_librarian'),
(34,'Can change librarian',9,'change_librarian'),
(35,'Can delete librarian',9,'delete_librarian'),
(36,'Can view librarian',9,'view_librarian'),
(37,'Can add old_ books',10,'add_old_books'),
(38,'Can change old_ books',10,'change_old_books'),
(39,'Can delete old_ books',10,'delete_old_books'),
(40,'Can view old_ books',10,'view_old_books'),
(41,'Can add students_old',11,'add_students_old'),
(42,'Can change students_old',11,'change_students_old'),
(43,'Can delete students_old',11,'delete_students_old'),
(44,'Can view students_old',11,'view_students_old'),
(45,'Can add students_current',12,'add_students_current'),
(46,'Can change students_current',12,'change_students_current'),
(47,'Can delete students_current',12,'delete_students_current'),
(48,'Can view students_current',12,'view_students_current'),
(49,'Can add share_book',13,'add_share_book'),
(50,'Can change share_book',13,'change_share_book'),
(51,'Can delete share_book',13,'delete_share_book'),
(52,'Can view share_book',13,'view_share_book'),
(53,'Can add request',14,'add_request'),
(54,'Can change request',14,'change_request'),
(55,'Can delete request',14,'delete_request'),
(56,'Can view request',14,'view_request'),
(57,'Can add old_book_request',15,'add_old_book_request'),
(58,'Can change old_book_request',15,'change_old_book_request'),
(59,'Can delete old_book_request',15,'delete_old_book_request'),
(60,'Can view old_book_request',15,'view_old_book_request'),
(61,'Can add fines',16,'add_fines'),
(62,'Can change fines',16,'change_fines'),
(63,'Can delete fines',16,'delete_fines'),
(64,'Can view fines',16,'view_fines'),
(65,'Can add feedback',17,'add_feedback'),
(66,'Can change feedback',17,'change_feedback'),
(67,'Can delete feedback',17,'delete_feedback'),
(68,'Can view feedback',17,'view_feedback'),
(69,'Can add complaint',18,'add_complaint'),
(70,'Can change complaint',18,'change_complaint'),
(71,'Can delete complaint',18,'delete_complaint'),
(72,'Can view complaint',18,'view_complaint'),
(73,'Can add chat',19,'add_chat'),
(74,'Can change chat',19,'change_chat'),
(75,'Can delete chat',19,'delete_chat'),
(76,'Can view chat',19,'view_chat'),
(77,'Can add booknumber_table',20,'add_booknumber_table'),
(78,'Can change booknumber_table',20,'change_booknumber_table'),
(79,'Can delete booknumber_table',20,'delete_booknumber_table'),
(80,'Can view booknumber_table',20,'view_booknumber_table');

/*Table structure for table `auth_user` */

DROP TABLE IF EXISTS `auth_user`;

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

/*Data for the table `auth_user` */

insert  into `auth_user`(`id`,`password`,`last_login`,`is_superuser`,`username`,`first_name`,`last_name`,`email`,`is_staff`,`is_active`,`date_joined`) values 
(1,'pbkdf2_sha256$260000$enHgGqMdzunPzFjygaV1JA$dKntNheqpvFG3mCny+bYZ2GVf6u4t6Q3KAkwhYQe8M8=','2025-11-13 04:24:53.987235',1,'admin','','','',1,1,'2025-11-07 15:38:10.000000'),
(2,'pbkdf2_sha256$260000$4DZmQIBI6nhfIdZ7Sfit5Y$gCI5IzlV1ODDML5Skm87XQ5tLja9ECWdeQwM6m/+a3k=','2025-11-08 04:26:00.577820',0,'a@gmail.com','jeevb','','a@gmail.com',0,1,'2025-11-07 15:42:06.161297'),
(3,'pbkdf2_sha256$260000$AJXOk4uiq2g0BcNBbZ6wz5$KIqjoJ+Ybtw2j8Iie7nwaNh8Pu7Ee0BpulOGYg/hDdQ=','2025-11-08 04:49:00.388706',0,'b@gmail.com','tcf','','b@gmail.com',0,1,'2025-11-07 15:42:41.070915'),
(4,'pbkdf2_sha256$260000$ol0N58HMkgFIkTHoLEEPVN$hMfg6do7cppocon4zPDrs+vZh+bTqFJCaQ4419CDyhE=','2025-11-13 05:02:33.187305',0,'ad@gmail.com','adnan','','ad@gmail.com',0,1,'2025-11-08 05:50:42.359735'),
(5,'pbkdf2_sha256$260000$WThh8Sqn9q4ZXtfkKzXyw0$JFjI85GopFQaMxCnZPenuQjb3TndsVMLAKgYDEOPO70=','2025-11-13 04:50:15.202967',0,'renjithk@gmail.com','renjith','','renjithk@gmail.com',0,1,'2025-11-08 10:35:08.668958'),
(6,'pbkdf2_sha256$260000$5fkpzV09FA4bXnsgOYJMgH$+0xp3qHQfzpTLWeeeVcmNmr+44gUxZTxMOnC94WPIO8=','2025-11-12 09:25:29.520678',0,'abc@gmail.com','anmigha','','abc@gmail.com',0,1,'2025-11-10 05:27:12.017127'),
(7,'pbkdf2_sha256$260000$QRGbhOn8f9FAQld3jkQ3qD$X4+/k1ryuu1nzKlYuciy35USHkgceUwm51lYJpJapDo=','2025-11-11 10:50:28.005021',0,'j@gmail.com','test student','','j@gmail.com',0,1,'2025-11-11 10:29:34.948017'),
(8,'pbkdf2_sha256$260000$jgdtoVPUxcbH9oHg179cSz$4exUakT5DkYXqHluq/isGZN1WmrX6/LON1muJ7XJKvA=','2025-11-11 11:05:01.019891',0,'o@gmail.com','old test student','','o@gmail.com',0,1,'2025-11-11 10:56:54.902139'),
(9,'pbkdf2_sha256$260000$kddSFNLUn3Lc1BGHJF3EMs$ivhwPYcTrn0P+2yv1+32hTpa+/5PgKCPdBDZL6tkqx0=',NULL,0,'akshay@gmail.com','akshay','','akshay@gmail.com',0,1,'2025-11-13 04:40:34.808479');

/*Table structure for table `auth_user_groups` */

DROP TABLE IF EXISTS `auth_user_groups`;

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

/*Data for the table `auth_user_groups` */

insert  into `auth_user_groups`(`id`,`user_id`,`group_id`) values 
(1,1,1),
(2,2,4),
(3,3,2),
(4,4,4),
(5,5,3),
(6,6,2),
(7,7,4),
(8,8,2),
(9,9,3);

/*Table structure for table `auth_user_user_permissions` */

DROP TABLE IF EXISTS `auth_user_user_permissions`;

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `auth_user_user_permissions` */

/*Table structure for table `django_admin_log` */

DROP TABLE IF EXISTS `django_admin_log`;

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `django_admin_log` */

insert  into `django_admin_log`(`id`,`action_time`,`object_id`,`object_repr`,`action_flag`,`change_message`,`content_type_id`,`user_id`) values 
(1,'2025-11-07 15:38:43.285019','1','admin',1,'[{\"added\": {}}]',3,1),
(2,'2025-11-07 15:39:03.791050','2','old student',1,'[{\"added\": {}}]',3,1),
(3,'2025-11-07 15:39:33.012471','3','librarian',1,'[{\"added\": {}}]',3,1),
(4,'2025-11-07 15:39:53.948088','4','current student',1,'[{\"added\": {}}]',3,1),
(5,'2025-11-07 15:40:07.746270','1','admin',2,'[{\"changed\": {\"fields\": [\"Groups\"]}}]',4,1);

/*Table structure for table `django_content_type` */

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=latin1;

/*Data for the table `django_content_type` */

insert  into `django_content_type`(`id`,`app_label`,`model`) values 
(1,'admin','logentry'),
(2,'auth','permission'),
(3,'auth','group'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(6,'sessions','session'),
(7,'myapp','book_issue_table'),
(8,'myapp','books'),
(9,'myapp','librarian'),
(10,'myapp','old_books'),
(11,'myapp','students_old'),
(12,'myapp','students_current'),
(13,'myapp','share_book'),
(14,'myapp','request'),
(15,'myapp','old_book_request'),
(16,'myapp','fines'),
(17,'myapp','feedback'),
(18,'myapp','complaint'),
(19,'myapp','chat'),
(20,'myapp','booknumber_table');

/*Table structure for table `django_migrations` */

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=latin1;

/*Data for the table `django_migrations` */

insert  into `django_migrations`(`id`,`app`,`name`,`applied`) values 
(1,'contenttypes','0001_initial','2025-11-07 15:37:44.721906'),
(2,'auth','0001_initial','2025-11-07 15:37:44.917438'),
(3,'admin','0001_initial','2025-11-07 15:37:44.959365'),
(4,'admin','0002_logentry_remove_auto_add','2025-11-07 15:37:44.959365'),
(5,'admin','0003_logentry_add_action_flag_choices','2025-11-07 15:37:44.959365'),
(6,'contenttypes','0002_remove_content_type_name','2025-11-07 15:37:44.991691'),
(7,'auth','0002_alter_permission_name_max_length','2025-11-07 15:37:45.009514'),
(8,'auth','0003_alter_user_email_max_length','2025-11-07 15:37:45.022360'),
(9,'auth','0004_alter_user_username_opts','2025-11-07 15:37:45.028333'),
(10,'auth','0005_alter_user_last_login_null','2025-11-07 15:37:45.038193'),
(11,'auth','0006_require_contenttypes_0002','2025-11-07 15:37:45.038193'),
(12,'auth','0007_alter_validators_add_error_messages','2025-11-07 15:37:45.038193'),
(13,'auth','0008_alter_user_username_max_length','2025-11-07 15:37:45.065036'),
(14,'auth','0009_alter_user_last_name_max_length','2025-11-07 15:37:45.073641'),
(15,'auth','0010_alter_group_name_max_length','2025-11-07 15:37:45.095264'),
(16,'auth','0011_update_proxy_permissions','2025-11-07 15:37:45.100987'),
(17,'auth','0012_alter_user_first_name_max_length','2025-11-07 15:37:45.118855'),
(18,'myapp','0001_initial','2025-11-07 15:37:45.813319'),
(19,'sessions','0001_initial','2025-11-07 15:37:45.831847'),
(20,'myapp','0002_old_books_status','2025-11-10 10:00:49.923767'),
(21,'myapp','0003_old_books_stock','2025-11-11 03:59:38.640014');

/*Table structure for table `django_session` */

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `django_session` */

insert  into `django_session`(`session_key`,`session_data`,`expire_date`) values 
('t71sf29tp4d0wrfgtlrx6t3cwqybwanh','.eJxVjEEOwiAQRe_C2pAB2kJduu8ZyMxApWogKe3KeHdp0oVu_3vvv4XHfUt-r3H1SxBXocXldyPkZ8wHCA_M9yK55G1dSB6KPGmVUwnxdTvdv4OENbVaRTKOOaBG2xHGngDVGMjAzBYt2RE0u74DRcNsmwjatASMjgOTQ_H5Ag5DOMo:1vHOcA:HFVwDg764fL7vBb3YDWl6qY-oeDdL6UnUQnkv23Qpzk','2025-11-21 15:43:02.012236'),
('wmwwdb4yumxud3ah7ciwvhfs4y2gy853','.eJxVjEEOwiAQRe_C2pAB2kJduu8ZyMxApWogKe3KeHdp0oVu_3vvv4XHfUt-r3H1SxBXocXldyPkZ8wHCA_M9yK55G1dSB6KPGmVUwnxdTvdv4OENbVaRTKOOaBG2xHGngDVGMjAzBYt2RE0u74DRcNsmwjatASMjgOTQ_H5Ag5DOMo:1vHZcx:4FbFe3xNIS00PHLN4hjpKNA4O05Ijky6XPmXPL9qjbM','2025-11-22 03:28:35.046491'),
('yfx3r68kpyxm2f3syuu0rlyb2eh1j7al','.eJxVjEEOwiAQRe_C2pAB2kJduu8ZyMxApWogKe3KeHdp0oVu_3vvv4XHfUt-r3H1SxBXocXldyPkZ8wHCA_M9yK55G1dSB6KPGmVUwnxdTvdv4OENbVaRTKOOaBG2xHGngDVGMjAzBYt2RE0u74DRcNsmwjatASMjgOTQ_H5Ag5DOMo:1vHZrB:NaqVce1K-HPovTGNvUpgntK_2hTT3AL2CcEjuonn7Os','2025-11-22 03:43:17.739599'),
('bkekusv65fz9ajnsty4gyui2o88dd7zd','.eJxVjDsOwjAQBe_iGll28JeSnjNEu941DiBbipMKcXdkKQW0b2beW8ywb2XeO6_zQuIizuL0uyGkJ9cB6AH13mRqdVsXlEORB-3y1ohf18P9OyjQy6i9c2zQRsU6ppBNcKRsiAQ8UfBZMwA5rRCzgzgptuhdyORT8iEaJT5f8pE4Uw:1vHZrq:7LGBFgrXDcv_kx-llffX2zNQc7_-nTl-OpL5BfRuHtU','2025-11-22 03:43:58.602522'),
('lciowdkxuu13den3vku6td73aeosdg96','.eJxVjEEOwiAQRe_C2pAB2kJduu8ZyMxApWogKe3KeHdp0oVu_3vvv4XHfUt-r3H1SxBXocXldyPkZ8wHCA_M9yK55G1dSB6KPGmVUwnxdTvdv4OENbVaRTKOOaBG2xHGngDVGMjAzBYt2RE0u74DRcNsmwjatASMjgOTQ_H5Ag5DOMo:1vHZso:lA-StxvMO-yZRdZBwFQoIeNr7W-I8QAnCuCczvVm1RM','2025-11-22 03:44:58.899021'),
('j28turvnes3xbkgsrcblv3i1z7452tmf','.eJxVjEEOwiAQRe_C2pAB2kJduu8ZyMxApWogKe3KeHdp0oVu_3vvv4XHfUt-r3H1SxBXocXldyPkZ8wHCA_M9yK55G1dSB6KPGmVUwnxdTvdv4OENbVaRTKOOaBG2xHGngDVGMjAzBYt2RE0u74DRcNsmwjatASMjgOTQ_H5Ag5DOMo:1vHaAs:VFX5DOINn1hjz7bkq4vPPSBcw89NXOGbgDwajh-UGOA','2025-11-22 04:03:38.788296'),
('mv3uqwni22isa2cvfwq4ttf3lgbtyout','.eJxVjEEOwiAQRe_C2pAB2kJduu8ZyMxApWogKe3KeHdp0oVu_3vvv4XHfUt-r3H1SxBXocXldyPkZ8wHCA_M9yK55G1dSB6KPGmVUwnxdTvdv4OENbVaRTKOOaBG2xHGngDVGMjAzBYt2RE0u74DRcNsmwjatASMjgOTQ_H5Ag5DOMo:1vHaWW:U5B8FUSyD6LiyuZqFHF4ldrEBfdf729g0MqYIab-bsk','2025-11-22 04:26:00.610932'),
('4k9dtppe9iwo7mvf8ooet27yn6pl9whs','.eJxVjDsOwjAQBe_iGll28JeSnjNEu941DiBbipMKcXdkKQW0b2beW8ywb2XeO6_zQuIizuL0uyGkJ9cB6AH13mRqdVsXlEORB-3y1ohf18P9OyjQy6i9c2zQRsU6ppBNcKRsiAQ8UfBZMwA5rRCzgzgptuhdyORT8iEaJT5f8pE4Uw:1vHaaW:tgQkCWYgjIqfJSxAKsyRs2-Z7WCSaheoz_yAFvlAZA0','2025-11-22 04:30:08.776179'),
('5syoqebhdkry6g8agkjoe2ukcms3vwwe','.eJxVjDsOwjAQBe_iGll28JeSnjNEu941DiBbipMKcXdkKQW0b2beW8ywb2XeO6_zQuIizuL0uyGkJ9cB6AH13mRqdVsXlEORB-3y1ohf18P9OyjQy6i9c2zQRsU6ppBNcKRsiAQ8UfBZMwA5rRCzgzgptuhdyORT8iEaJT5f8pE4Uw:1vHasm:s72T3HQqXJXNfJQK7e9c2GfdCiUGPFwwZZNK1rTe_P0','2025-11-22 04:49:00.421545'),
('zgtj7yppn29d20m7nnscqqcmqa27bxt3','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vHgTy:6c3czEAjy894ibDj-rJQn39uApfDLb2wQN4fjDrKOoE','2025-11-22 10:47:46.158525'),
('0gsinz5f2232588wbopbptsxu73v2dg3','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vHgdR:JuwrMbRagHxG_oFFIkcSsuynT-DW_QXahgOcyjrrPzA','2025-11-22 10:57:33.332403'),
('fi099k99yd8eiero6t2iw8q6h3kug1po','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vHh1p:YfMEf8msucEP3SVf4XDxVPTvyfhmM3hSRtkfidJ66Ck','2025-11-22 11:22:45.525372'),
('nm7idgxp09xwb8j9tjb4clhyyxlas8tw','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vHh7o:DMe7QEjiAqz5CBsMllDWCX155haZ_LRLbHQTyIU3V9Q','2025-11-22 11:28:56.785183'),
('j92c3jatv0j6rdx6ytwkk4b4sblkoc8i','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vHhFC:dEWTyBBPykkZDLp8ipm-9pkAG3tOkfIBwhVcQnGgoS0','2025-11-22 11:36:34.110976'),
('64uwqhz7xdxsw8qmumwzr1v4p94mq0w5','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vI3wI:HbQa0p7P98fg-CarwRchh58N1BuWKy48QXyAP0SO6es','2025-11-23 11:50:34.910740'),
('jy2gl75sudk7c9dyqpev0p60mde0ihk9','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIJ3Y:JHlygcLJFRiw6W_YrXgMoWMHEfcxUtrRsX3ua2GyL5U','2025-11-24 03:59:04.281212'),
('bu36r6t01cc9zw9lw89f4apx32atmmy4','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIJCL:VurHVL13TEgaPkAT36DzEFpWEyPGzTOr1BecCv9CnoE','2025-11-24 04:08:09.791204'),
('3o71dfkibtiiofwa9lz1aieu50hcbc75','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIK9l:5w3n7iYXvb4LbdCO-yHCmXOM90sa4ByS5WatBh8xTM8','2025-11-24 05:09:33.161347'),
('a9snn6u64s53pmtye4w2rqw6emvl9tin','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIKR3:Oy8w1JUzZsITvGU3OKEiox2S3HL1ywo4dWX_c-AfbyQ','2025-11-24 05:27:25.704297'),
('3ejbkoklgkfkgopmgowrndf48kxcyusy','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIKta:Cr9Ha-K7L3OjLiNcIQprkxhO_tej24gGo238nTnLMn0','2025-11-24 05:56:54.587308'),
('5jf614sehm13dvwp4gm6vzz6g3aqwrp8','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIL51:wmxvXOQeB7MdmnVlVDnFyqx5wwnRW_yiZrwDABocVUA','2025-11-24 06:08:43.279783'),
('rw16esy5g82mks7dbs8hxfnb9bkdc7xh','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vILAs:5ycxRq8nbpkogx6nmNQ6FJMyO9Q9lh8qcDS2fGZC-Q0','2025-11-24 06:14:46.572383'),
('jzk4t440dvnlhwynpn93s3p0ymfqay4j','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vILID:lv1adyYrN0Dg54N2UWaeW719hD11PbfO21_pM1tc03c','2025-11-24 06:22:21.668845'),
('23ctaf7sbksloapqepfa25x1xeffilb6','.eJxVjDsOwyAQBe9CHaGA-axTpvcZELBscBKBZOwqyt1tJBdJO2_mfZjz25rd1tLiZmQ3ZtjllwUfX6n0AZ--PCqPtazLHHhX-Lk2PlVM7_vp_h1k33KvKWoYpYCEaogIBCKYAFdQBkBopcmSRBMJ0A4ygLWEXooj6nQk9t0B6JA4BQ:1vILPS:PT4FX0QTclEEI0OcSNBCSo8QglhLJzrCZ1HTiFritlg','2025-11-24 06:29:50.169443'),
('s9sn1su890akypxqx7b687z4xvbt02vu','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vILRx:sqRneixsrN_5dCek3b91piT_TRITlUgH3bUrdvhTLPw','2025-11-24 06:32:25.175243'),
('y9xkv9j9q0i2ggu62w81umibs3cetsqm','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vILaw:Xn9EIfYWjcr-2tOScgmCkzFzq2hRmRoaQ-hDazI0_IA','2025-11-24 06:41:42.714569'),
('zda916557g915clo4yovr9qo2wiapzei','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vILfu:00SR2nNQJUgTftdjMeoKs-4HnCF-3NQoYOiPU30Yoic','2025-11-24 06:46:50.514040'),
('0909u8rp41te5uphcqay8pbl7v5utudj','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vILmi:UXrlzQv_DJ0L3nRYhpdDxEp-hYfuFLFyabPn1MW87dc','2025-11-24 06:53:52.718490'),
('zqs3bgzsz7bk2jyfu813er0sv9w3hwnw','.eJxVjDsOwyAQBe9CHaGA-axTpvcZELBscBKBZOwqyt1tJBdJO2_mfZjz25rd1tLiZmQ3ZtjllwUfX6n0AZ--PCqPtazLHHhX-Lk2PlVM7_vp_h1k33KvKWoYpYCEaogIBCKYAFdQBkBopcmSRBMJ0A4ygLWEXooj6nQk9t0B6JA4BQ:1vIMCK:BZwl7zgUwq3L0npxo_g6T_l9L_65T2HON6sVDzOrdqI','2025-11-24 07:20:20.733001'),
('c8qdl8g0dxv6x8tws83qe4sh3b5t5q9z','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIMJK:TDbtzYP8830BaqZwUpOIwl7vEpvJCZSVi32II_ADMbY','2025-11-24 07:27:34.361473'),
('zcr9ovbs37aembv2n6o10qrjvjfyxtje','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIMdY:9UHPnXb8ChTZLAdQ0t3JMbHhdfnck7zxErGhfzlZAlI','2025-11-24 07:48:28.074923'),
('d0elo18h1ejqb2cutvs3wu4x1ced7emp','.eJxVjDsOwyAQBe9CHaGA-axTpvcZELBscBKBZOwqyt1tJBdJO2_mfZjz25rd1tLiZmQ3ZtjllwUfX6n0AZ--PCqPtazLHHhX-Lk2PlVM7_vp_h1k33KvKWoYpYCEaogIBCKYAFdQBkBopcmSRBMJ0A4ygLWEXooj6nQk9t0B6JA4BQ:1vIMqI:BHu5cuQCXN_jTylcrRXJjO8ycPxMnpsKO58aGlwIBqQ','2025-11-24 08:01:38.818426'),
('jy8b8cuim4b6jm3h4964ldjtrnrxq29w','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIMsZ:urFD-UuNmEt3KWTn6KDPjduG_NBi_8Y1atBJlyA04Xk','2025-11-24 08:03:59.977706'),
('j0fk34e3qnor9zu7or5p1onwrwltkwus','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vINIG:lp1oY8e6JW7jtzMPs_zLbtg19fIt9pvJdfvFL5mFZLE','2025-11-24 08:30:32.013606'),
('fya9c5hsxkdnmq0fxijc7c01vn1bzdr9','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vINpR:o15sykiaogxcAgrelCH22g_MliqXVropdtMsc901dcs','2025-11-24 09:04:49.872879'),
('o3k4hkvvp8lfnqqhp3i56wofrokyccz8','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vINzI:qD6yslU_lSSRNTS-X3XLYV_pnSqTMyoFng2pwFWx5Sk','2025-11-24 09:15:00.968581'),
('4bg1o5cua9ukzr8iq9gr1ov3mltwvd7f','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIOPU:x_wyx6JuJ3tEShuvn5FdllPESpQOc1OXtAvrObXdrdE','2025-11-24 09:42:04.102922'),
('2hcnl215buxpi26quqak13tfcprkt1f3','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIOnq:rGrZ4muXH9Cu2b2bhJhGUbCmdNWlGV0_-stx3ccDh88','2025-11-24 10:07:14.678158'),
('5qh0ewiy1h557mnm8tuoxmm295wat6xt','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIP4L:7yiLaseYwagRLLyrXnzp6wdtffMoBNuswrwa5sKSC-4','2025-11-24 10:24:17.654174'),
('tc6vuo7ggnoixt3rlm21kgjfzfh1vq0x','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIPmw:ODloNn3aYCIUzn0tq30VPkA_jy3xrcLmgAXZhRDAnUA','2025-11-24 11:10:22.492521'),
('swheeimxq3ldew5avaw4lst4lkfqhno8','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIQep:NQTatPkAuDgfxq9GZMduHcDrRxCYOG9-9--OsvFXELY','2025-11-24 12:06:03.768550'),
('6u5xoj91w1i9wpiot6li0v1dgau2fhzp','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIf4W:9r3XdA3MKv2buq6Xsb_7vPam8eggR7qpPkefa6pz8QM','2025-11-25 03:29:32.314849'),
('ewwz8bbgawl4odrt92lqqty43vupwfxk','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIf77:hT-FREri9tm7e59vRGvVui9r0cGQjWIs0HE7T9-4-uk','2025-11-25 03:32:13.321627'),
('jbwq1gand44h6mzd4bs4i7vvbf92vkdw','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIf8c:7XOHhUQfJvDBGl7pV2KoUFjj0LMPsXwxwEXl3DZgado','2025-11-25 03:33:46.053267'),
('pwkwv1b1ddvehlqj5skey5teqnuztod2','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIfQX:ptOAzmWz7WXLHF6eq3Y2bXpgUlyohVYCdO5OXneSFYw','2025-11-25 03:52:17.399165'),
('1zwmx3kscwx8f7x1ykht9wkbxcid9vaa','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIfge:PDnG2X6rswNZkFpYc0OqYAI7wzuF7K4AHkg7eGzpkgI','2025-11-25 04:08:56.463344'),
('d6d3350zy6b62m9pnucj2mr92t2obal1','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIfoc:XfSxcZ7Jg4AeeeQR0SxQWPtWrrJ7ZsPqt6eptwmCHh8','2025-11-25 04:17:10.350300'),
('9tuapurjuopu051737crzlyg0nszewlj','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIfq2:v9lJNN0C-wETGClvpCt_qN0teYRPtz-NZOoU88zKAsY','2025-11-25 04:18:38.263529'),
('fiqbqupu4m7pl4bxlnanzao7rqz30vvb','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIiZU:1jBKDEZ2VCAC4ofE6H9029cOg-5ca9_PemryCaGRzX4','2025-11-25 07:13:44.760570'),
('1gi2viqyjqtl0f9nsebiehjyswqsbl5d','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIif9:GzR0Elmc59xrZeaN-puSZFdW4DeMrcEPz-ZI5YJ0hlY','2025-11-25 07:19:35.103651'),
('yxoathmme71rzmfrtj54dq9i662btv93','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vIk5g:nqSfMtk2VsS92NJCGZG37XM3hmSaU2vf_c46QibrAWw','2025-11-25 08:51:04.441292'),
('obr3nfio79lh3hrukh3l0nwqrbfpts3s','.eJxVjM0OwiAQhN-FsyGA7kI9eu8zkOVnpWogKe3J-O62SQ96mmS-b-YtPK1L8WvPs5-SuAorTr9doPjMdQfpQfXeZGx1macgd0UetMuxpfy6He7fQaFetjVCHBAcEWadAgOScwTM9kxKGR1YZ4AtAKwzyGA0G6UdEg5kLwDi8wXmTjdQ:1vIlgB:gcJuXsTge2HZMI9j6RVqp_asZxX1ZExRaIiwhzlwLvo','2025-11-25 10:32:51.942238'),
('nb4toxequhq5shao8ip1znx2y9fwhy6x','.eJxVjM0OwiAQhN-FsyGA7kI9eu8zkOVnpWogKe3J-O62SQ96mmS-b-YtPK1L8WvPs5-SuAorTr9doPjMdQfpQfXeZGx1macgd0UetMuxpfy6He7fQaFetjVCHBAcEWadAgOScwTM9kxKGR1YZ4AtAKwzyGA0G6UdEg5kLwDi8wXmTjdQ:1vIlgJ:uVZKPGCvCO6JljbqPH6Scku7TkZIGOvHWD2XhxWZ9x4','2025-11-25 10:32:59.265906'),
('hlmrrt4rxa6ifbfhpv38u43shtaom7zj','.eJxVjDsOwjAQBe_iGlnxZ82akp4zRLtehwSQLcVJhbg7iZQC2jcz7616WpexX1ue-0nURYE6_W5M6ZnLDuRB5V51qmWZJ9a7og_a9K1Kfl0P9-9gpDZuNZ7JJJYtcCGTAdNFQ5AsBDcMNvoOAdEzI_jEngnFRiHhkKBDZwb1-QLw4jgp:1vJPHj:DkGrcouer1gHP5zCtcWaLe7JC5XW1sDWiSzFTyTf7_0','2025-11-27 04:50:15.202967'),
('znvz5rjxxhw5dm950sph81uua6lssxdc','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vIln9:qImX8CAL8tZhR5Dpgc2Z4Mbz9mnnuSxuF9MjnK2gihs','2025-11-25 10:40:03.737111'),
('10e5v1ybdfnxqqspdctpu1xu1hpajwav','.eJxVjM0OwiAQhN-FsyGA7kI9eu8zkOVnpWogKe3J-O62SQ96mmS-b-YtPK1L8WvPs5-SuAorTr9doPjMdQfpQfXeZGx1macgd0UetMuxpfy6He7fQaFetjVCHBAcEWadAgOScwTM9kxKGR1YZ4AtAKwzyGA0G6UdEg5kLwDi8wXmTjdQ:1vIlxE:nah3RiiusuqgUbBZNA1ghDSZAy-wKpCqpV4YAah2Roc','2025-11-25 10:50:28.018021'),
('vcku9ethbvjozwdd1qs5u6npapv2o8ho','e30:1vIm3c:UDEvLesJfDolKo29XJbJd8kjCQTUaDRtng56TgUez2I','2025-11-25 10:57:04.607534'),
('b1hp1hc581d1lxhiv8uhotkdgzk2r9n4','e30:1vIm3g:BgiEpxeVrYAYUbjJVNWCr-jnhXLBn-DpqPYnAlUbKi4','2025-11-25 10:57:08.814258'),
('4hea5jqfsn6npsleqzttfujszhfgd1fg','e30:1vIm3o:L9vFuWT1BkHSrm41UFpOl_Z0zgqNBjRPyBq9QHKygyQ','2025-11-25 10:57:16.413438'),
('nucjzlctjpdo3alqb5h6c2d6kyrg6tfr','e30:1vIm40:cuFwPPV15mbwskDB3aA9FExhy1GTAfTrQP7mNzu3A68','2025-11-25 10:57:28.484777'),
('b7hu041jtckkhi0o2z0asmjghct40o4p','e30:1vIm4G:YACTurQfaA2n_U5IwbKds6up4_js5g_7Pzx_eGFVbiU','2025-11-25 10:57:44.167534'),
('rerzd76176o183n2a7spx6dq7lxu4zne','.eJxVjEEOwiAQRe_C2pBBYAou3fcMZBhAqoYmpV0Z765NutDtf-_9lwi0rTVsPS9hSuIinDj9bpH4kdsO0p3abZY8t3WZotwVedAuxznl5_Vw_w4q9fqtbcqFjYZC_uxViZwGdAYHBEBLiJG9McQFgEErcAmURcPaEaFymsT7A-ZAN2c:1vImAf:amQhkNyJPaWZpZ0ltGL_bYyixOpHGAC2xCAGvgJ7NC8','2025-11-25 11:04:21.599108'),
('4z2p30qyfu9jhb70uxs11jsjqg7kng1y','.eJxVjEEOwiAQRe_C2pBBYAou3fcMZBhAqoYmpV0Z765NutDtf-_9lwi0rTVsPS9hSuIinDj9bpH4kdsO0p3abZY8t3WZotwVedAuxznl5_Vw_w4q9fqtbcqFjYZC_uxViZwGdAYHBEBLiJG9McQFgEErcAmURcPaEaFymsT7A-ZAN2c:1vImB8:xOAX-8SExFrLXf11iHNllASb26ipSA3ZVJNk_QCWMsk','2025-11-25 11:04:50.494841'),
('p30s7u20yfk1ckkw5l42gnggtkwbh8tl','.eJxVjEEOwiAQRe_C2pBBYAou3fcMZBhAqoYmpV0Z765NutDtf-_9lwi0rTVsPS9hSuIinDj9bpH4kdsO0p3abZY8t3WZotwVedAuxznl5_Vw_w4q9fqtbcqFjYZC_uxViZwGdAYHBEBLiJG9McQFgEErcAmURcPaEaFymsT7A-ZAN2c:1vImBJ:Vnvd6r0eJKPZ5AmNgioaRkSyexD1GTfBLWwuoQkVBz4','2025-11-25 11:05:01.033823'),
('r4ufdh2yzki8cn969abzegextqcbsbq3','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ1bI:EVTbnyksXWkg_6lUjwCppq8kRMxwv-OqvEMXDh8F6p4','2025-11-26 03:32:52.743232'),
('pqae6y5b5l1mwcc2rms5jnylzvo2m3ld','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ1jN:fDsB2olLee3Jvw9dkT1zWItN9tR7kl9zoSDLbLE6pcQ','2025-11-26 03:41:13.868987'),
('14xta5eoxx43415dq4qsat8uqrfmiyld','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ3y5:r_hHgIF2EEFB_KnjXa36Tl2cVW_MCiHkPvbAMWQE6fc','2025-11-26 06:04:33.456770'),
('iniixhjox7se8vp1kcgy1epq62dyse97','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ4nK:CNmys7VN-mW06gLJuOihNC6bw5ZSY5PWDJHb5spe16Y','2025-11-26 06:57:30.153805'),
('sn7olrxw26svugpqgjqj26kssunpndz4','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ4ou:5Ez4L2sYgbHRYJLlVfoD3Xs2NlJZxWu6qDdXCfEszoM','2025-11-26 06:59:08.664134'),
('vn66qxaqsiyu29o1uewl6w7g7n9o6vue','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ4tN:Gphy9hcUMZ4HtiWz4SLeHHSZHOHBUrhDhx3dLMdXAIQ','2025-11-26 07:03:45.062332'),
('zu806jsjmcd4wa6uxrmjtawvzs4jdg79','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ4xI:e4yGKodDYVeTCUAMcHlKedGAkSwjZyo_l9UlTANs87g','2025-11-26 07:07:48.675019'),
('phvopkis23gey124dh8bf5394axap696','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vJ50g:jgF6qBrNN6atXNvA7GbLir5e0JF6AxFIKgdrKDgL8QM','2025-11-26 07:11:18.055279'),
('ypimgd6mhkxi2smayfudpaza46di5fas','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ51U:_0tInfiokBZOAPPggDs9IkpE1FrTv8a5C5a57NMD3SE','2025-11-26 07:12:08.814183'),
('yfzm7sm2646256s1c9vugn6o9lhbvqi5','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ52A:W8QkVxHajYE39eqDR95NmfxyX229YV-F7npG1klN28w','2025-11-26 07:12:50.599888'),
('0y7u9io4rk2fxxbjlhs9kf81j1yglicm','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ5KJ:CNInPk0ZrNQehmRtmclNRHwyGVlVw78QgjxmUkdfN3Y','2025-11-26 07:31:35.433643'),
('v9csq44e3ge1cnlkgca5mhutvuu6ptgw','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ69m:qXmjHByNbxjM1dGG92CLhW1EfPP9h8WjDAy3Xbtw7lM','2025-11-26 08:24:46.727975'),
('w3c8dyl3dk5k5atnqhdzmokr5kxkh4fm','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ6HM:Ta9e3FIpLo6qBAr0tAAbHD6v1DM9Gx-Byytyh-LsUME','2025-11-26 08:32:36.943384'),
('va82pert93ulk8f4bz4pvmlr6ujw0fgc','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ6Hk:f9m8mJavC0AgcOmr8vFtp_cqBl203LZKbP9dt-5HMso','2025-11-26 08:33:00.907031'),
('2yw910ry2xgj6ygtv3q7lozrdds5q9bx','.eJxVjDkOwkAQBP-yMVp58DVLSM4brDmxAa0lHxHi79iSA4ha6qrud-hoXfpunW3qBg2X0ITTb8ckT8s70Afl-xhlzMs0cNyVeNA53ka11_Vw_w56mvtt7USohsLIqKUn85qx1ta9gaKEBFK7cHKpAGxLK6rCBEHbs7YgZfh8ASkrOTU:1vJ76X:eqdnWZIkQgFSCqx0uISXtkopNNrRf-9TfGx82Hu1MJE','2025-11-26 09:25:29.536308'),
('pjzr92059svtmvuktdan5ep6b8ueq2ur','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ7Cp:Ca_nd-BBQ5Hcy2qs7IrS5GTb1ZIlR4NpR6UR9NQpO2U','2025-11-26 09:31:59.917406'),
('vhx6v4rohv7u0dfi0umkrj5h2awpvjlz','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ7Oy:Ft-JPh3DTys5ZvChfAmoARxVBLpBe0P6xAz2OMkUI6w','2025-11-26 09:44:32.007114'),
('qiq2d9sg1y0h1h9b6wrtguxdpkxbjnk5','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ7xF:tSpqgLCmZfbO4NKunQSjTNm-nMFs7onBwT-hGujOfuk','2025-11-26 10:19:57.097762'),
('l0vqr7thjdrrnmrd1focjy0al2bnt7my','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ8PL:ogGODUEz66UlNaBZhLUNdVhbHDjQj-2juCyaRl948A0','2025-11-26 10:48:59.042801'),
('fm45zp4z508cx0jfovg9upj40erseguv','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ8Ut:cfk5Jf-HQ6vN6BCXePYr4sqDauKI-AYBBjhKIRQNIe4','2025-11-26 10:54:43.448102'),
('69817stleefx0kh99frbvl7nuuvdgr47','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJ8xA:rBKwZV1tFwl23ixQZUvwlporxvJ7pXgN0nZs_hc0qnk','2025-11-26 11:23:56.959524'),
('97z7lb7wfp70tp9cdrgn9v67kj5u9wxj','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJNsg:QgqqkCSttGe9CLlLi59EYg-m6D80u7UhdEluHW5Ce0g','2025-11-27 03:20:18.733911'),
('icl4wuye56k01y2sxgaqsaeqfubbtt8b','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJPHF:diXzLGV-2tygUKqyMf0H6Yb_Boh1AbjE0K10J016swI','2025-11-27 04:49:45.853804'),
('0rsw1w5dkai3whju51bcvjjrjuj0jsgu','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJPK7:vrvX7wliUg8ob9YcqJbMf2DjfUkFeTKbaURQkJTN5DY','2025-11-27 04:52:43.924104'),
('tz8wntvdvv8vnmmcyx1322uhtk20bdld','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJPLb:zW6XvqgVWwwEd6_Ohs2H1eAdQrba-oIhPtGnT3KeQY4','2025-11-27 04:54:15.740389'),
('ii2ewi12lq63yfquiimlpjbygwk0nh5d','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJPS8:_B4UiBXqVuYcexoHFhYq4KdHuErwEiMJqucSCya3C2g','2025-11-27 05:01:00.268535'),
('p1wkrm6l8ibzou0ol7tseonfuwdq8b9s','.eJxVjDsOgzAQRO_iOrL8B1Km5wzW7nodk0RGwlBFuXtAokjKmfdm3iLCtpa4NV7ilMRVOHH57RDoyfUA6QH1Pkua67pMKA9FnrTJcU78up3u30GBVva1V9AHrbINHDSagckThS4j2LTHzoJ2iVXWOZCyCnHorbEJnGdNwYD4fAHodjgZ:1vJPTd:JjFCzxzXTcPhgy-wP7Fpibq4E6RJJSOBoUR9KjFsZOs','2025-11-27 05:02:33.197346');

/*Table structure for table `myapp_book_issue_table` */

DROP TABLE IF EXISTS `myapp_book_issue_table`;

CREATE TABLE `myapp_book_issue_table` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `issuedate` date NOT NULL,
  `returndate` date NOT NULL,
  `fine` bigint(20) NOT NULL,
  `status` varchar(200) NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  `REQUEST_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_book_issue_table_LOGIN_id_21ef4149` (`LOGIN_id`),
  KEY `myapp_book_issue_table_REQUEST_id_30968064` (`REQUEST_id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_book_issue_table` */

insert  into `myapp_book_issue_table`(`id`,`issuedate`,`returndate`,`fine`,`status`,`LOGIN_id`,`REQUEST_id`) values 
(10,'2025-11-12','2025-11-26',200,'Not-Returned',4,7),
(11,'2025-11-13','2025-11-27',500,'Not-Returned',4,8),
(7,'2025-11-12','2025-11-26',650,'Not-Returned',4,5);

/*Table structure for table `myapp_booknumber_table` */

DROP TABLE IF EXISTS `myapp_booknumber_table`;

CREATE TABLE `myapp_booknumber_table` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `serialnumber` bigint(20) NOT NULL,
  `BOOK_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_booknumber_table_BOOK_id_b0c55408` (`BOOK_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `myapp_booknumber_table` */

/*Table structure for table `myapp_books` */

DROP TABLE IF EXISTS `myapp_books`;

CREATE TABLE `myapp_books` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `authorname` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `details` varchar(100) NOT NULL,
  `language` varchar(100) NOT NULL,
  `establishedyear` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_books_LOGIN_id_1f368b77` (`LOGIN_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_books` */

insert  into `myapp_books`(`id`,`name`,`authorname`,`price`,`details`,`language`,`establishedyear`,`image`,`LOGIN_id`) values 
(1,'dsdsd','sdsd','5','sdsdsd','hindi','2001','pexels-pixabay-256455.jpg',5),
(3,'asasas','asas','11','asasas','english','2020','WhatsApp Image 2025-11-11 at 11.28.04 AM_90Tlfrk.jpeg',1),
(4,'sss55','55','20','wewewewe','hindi','2020','WhatsApp Image 2025-11-11 at 11.28.05 AM.jpeg',5),
(5,'asas','asas','454','4545454545','english','2020','WhatsApp Image 2025-11-11 at 11.28.05 AM_W6iwr5A.jpeg',5),
(6,'aadujeevitham hghg','benyamin','256','goat life','malayalam','2016','WhatsApp Image 2025-11-11 at 11.28.04 AM_AfNlqaP.jpeg',1);

/*Table structure for table `myapp_chat` */

DROP TABLE IF EXISTS `myapp_chat`;

CREATE TABLE `myapp_chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `chat` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `FROMID_id` int(11) NOT NULL,
  `TOID_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_chat_FROMID_id_c34a39e8` (`FROMID_id`),
  KEY `myapp_chat_TOID_id_c3a45261` (`TOID_id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_chat` */

insert  into `myapp_chat`(`id`,`chat`,`date`,`FROMID_id`,`TOID_id`) values 
(1,'ff','2025-11-08 09:56:10.058198',2,3),
(2,'sgdh','2025-11-08 09:59:06.349269',2,3),
(3,'hccj','2025-11-08 10:17:43.692406',3,2),
(4,'heyyy','2025-11-10 12:15:10.118899',4,6),
(5,'hh','2025-11-10 16:14:54.943930',6,4),
(6,'alo','2025-11-11 14:34:07.159963',4,6),
(7,'hhheeyyy','2025-11-11 14:34:12.848446',6,4),
(8,'hhhh','2025-11-11 14:34:18.051724',4,6),
(9,'fffdfc','2025-11-11 14:34:29.205178',6,4),
(15,'csvdg','2025-11-11 16:21:42.264444',7,6),
(14,'h','2025-11-11 16:21:40.571851',7,6),
(13,'xhx','2025-11-11 15:08:17.147187',4,6),
(16,'hhhfcc','2025-11-11 17:19:40.646494',8,7),
(17,'ygcv','2025-11-11 17:19:49.996213',7,8);

/*Table structure for table `myapp_complaint` */

DROP TABLE IF EXISTS `myapp_complaint`;

CREATE TABLE `myapp_complaint` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `complaint` varchar(200) NOT NULL,
  `date` varchar(200) NOT NULL,
  `reply` varchar(200) NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_complaint_LOGIN_id_57f588ca` (`LOGIN_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_complaint` */

insert  into `myapp_complaint`(`id`,`complaint`,`date`,`reply`,`LOGIN_id`) values 
(1,'ggggvv','2025-11-10 12:39:08.890707','repltttttt',4),
(2,'bfhu','2025-11-11 16:06:11.682216','pending',7);

/*Table structure for table `myapp_feedback` */

DROP TABLE IF EXISTS `myapp_feedback`;

CREATE TABLE `myapp_feedback` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `feedback` varchar(200) NOT NULL,
  `date` varchar(200) NOT NULL,
  `rating` double NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_feedback_LOGIN_id_7243a689` (`LOGIN_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_feedback` */

insert  into `myapp_feedback`(`id`,`feedback`,`date`,`rating`,`LOGIN_id`) values 
(1,'by tv v','2025-11-10 12:25:38.122754',3,4),
(2,'ggfvg','2025-11-10 12:36:55.752669',3,4),
(3,'dhd','2025-11-11 16:06:03.822608',3,7);

/*Table structure for table `myapp_fines` */

DROP TABLE IF EXISTS `myapp_fines`;

CREATE TABLE `myapp_fines` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `amount` bigint(20) NOT NULL,
  `date` date NOT NULL,
  `status` varchar(200) NOT NULL,
  `ISSUE_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_fines_ISSUE_id_5cb384bb` (`ISSUE_id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_fines` */

insert  into `myapp_fines`(`id`,`amount`,`date`,`status`,`ISSUE_id`) values 
(9,100,'2025-11-12','paid',7),
(8,500,'2025-11-12','paid',7),
(10,50,'2025-11-12','paid',7),
(15,60,'2025-11-12','paid',10),
(14,140,'2025-11-12','paid',10),
(16,500,'2025-11-13','unpaid',11);

/*Table structure for table `myapp_librarian` */

DROP TABLE IF EXISTS `myapp_librarian`;

CREATE TABLE `myapp_librarian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `qualification` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_librarian_LOGIN_id_31123020` (`LOGIN_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_librarian` */

insert  into `myapp_librarian`(`id`,`name`,`email`,`place`,`phone`,`photo`,`qualification`,`status`,`LOGIN_id`) values 
(1,'renjith k','renjithk@gmail.com','mplrm','7234567890','l1.jpg','bcav','Active',5),
(2,'akshay','akshay@gmail.com','ekm','8876543210','DD_1WqIk3R.jpg','bca','Active',9);

/*Table structure for table `myapp_old_book_request` */

DROP TABLE IF EXISTS `myapp_old_book_request`;

CREATE TABLE `myapp_old_book_request` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `status` varchar(50) NOT NULL,
  `OLD_BOOK_id` bigint(20) NOT NULL,
  `STUDENTS_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_old_book_request_OLD_BOOK_id_fa7d342c` (`OLD_BOOK_id`),
  KEY `myapp_old_book_request_STUDENTS_id_bfdce162` (`STUDENTS_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_old_book_request` */

insert  into `myapp_old_book_request`(`id`,`date`,`status`,`OLD_BOOK_id`,`STUDENTS_id`) values 
(8,'2025-11-11','rejected',7,3),
(7,'2025-11-11','approved',5,3),
(6,'2025-11-11','rejected',5,2),
(5,'2025-11-11','pending',1,2);

/*Table structure for table `myapp_old_books` */

DROP TABLE IF EXISTS `myapp_old_books`;

CREATE TABLE `myapp_old_books` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `details` varchar(100) NOT NULL,
  `language` varchar(100) NOT NULL,
  `establishedyear` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `STUDENT_id` bigint(20) NOT NULL,
  `status` varchar(100) NOT NULL,
  `stock` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_old_books_STUDENT_id_d36f3873` (`STUDENT_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_old_books` */

insert  into `myapp_old_books`(`id`,`name`,`price`,`details`,`language`,`establishedyear`,`image`,`STUDENT_id`,`status`,`stock`) values 
(1,'akaka','22','wjana','ajaj','2001','old_book_1762573483743.jpg',1,'not donated','0'),
(2,'wjaj','22','jsjsjddxxcff','zjjsj','2001','1000097922.jpg',2,'donated','1'),
(3,'fggvv','55','gtgtvtvtvtbyyb','hhb','2020','old_book_1762769318043.jpg',2,'donated','1'),
(4,'rff','88','ftxcccccvyx','xrz','2000','old_book_1762770449456.jpg',2,'donated','1'),
(5,'nbook','55','gjgvyggvhhvggv','ehhh','2020','old_book_1762831916986.jpg',2,'not donated','0'),
(6,'hh','1000','vebd hdjudiid jjdjjdjr','eng','2002','old_book_1762859164101.jpg',3,'donated','1'),
(7,'bbb','55','sushjsjsshsh','shsh','2020','old_book_1762861626137.jpg',3,'not donated','1');

/*Table structure for table `myapp_request` */

DROP TABLE IF EXISTS `myapp_request`;

CREATE TABLE `myapp_request` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `status` varchar(50) NOT NULL,
  `BOOK_id` bigint(20) NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_request_BOOK_id_bd46bebf` (`BOOK_id`),
  KEY `myapp_request_LOGIN_id_e469b549` (`LOGIN_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_request` */

insert  into `myapp_request`(`id`,`date`,`status`,`BOOK_id`,`LOGIN_id`) values 
(8,'2025-11-13','Accepted',1,4),
(7,'2025-11-12','Accepted',1,4),
(6,'2025-11-12','Accepted',1,4),
(5,'2025-11-12','Accepted',1,4);

/*Table structure for table `myapp_share_book` */

DROP TABLE IF EXISTS `myapp_share_book`;

CREATE TABLE `myapp_share_book` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `status` varchar(50) NOT NULL,
  `LIBRARY_id` bigint(20) NOT NULL,
  `OLD_BOOK_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_share_book_LIBRARY_id_eb95729e` (`LIBRARY_id`),
  KEY `myapp_share_book_OLD_BOOK_id_e8840895` (`OLD_BOOK_id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_share_book` */

insert  into `myapp_share_book`(`id`,`date`,`status`,`LIBRARY_id`,`OLD_BOOK_id`) values 
(10,'2025-11-11','Rejected',1,7),
(9,'2025-11-11','pending',1,6),
(8,'2025-11-11','Rejected',1,6),
(7,'2025-11-11','Accepted',1,6),
(6,'2025-11-10','Rejected',1,4),
(11,'2025-11-11','Rejected',1,7);

/*Table structure for table `myapp_students_current` */

DROP TABLE IF EXISTS `myapp_students_current`;

CREATE TABLE `myapp_students_current` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `department` varchar(100) NOT NULL,
  `registernumber` varchar(100) NOT NULL,
  `semester` bigint(20) NOT NULL,
  `gender` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_students_current_LOGIN_id_2d27770c` (`LOGIN_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_students_current` */

insert  into `myapp_students_current`(`id`,`name`,`email`,`department`,`registernumber`,`semester`,`gender`,`phone`,`photo`,`status`,`LOGIN_id`) values 
(1,'jeevb','a@gmail.com','fggg','gghg',556,'male','5555555555','current_student_1762530128659.jpg','Active',2),
(2,'adnan','ad@gmail','Bca','ATATBCA023',6,'male','9234567890','current_student_1762581041442.jpg','Active',4),
(3,'test student','j@gmail.com','Bca','ATATBCA033',6,'male','6234567890','current_student_1762856975310.jpg','Active',7);

/*Table structure for table `myapp_students_old` */

DROP TABLE IF EXISTS `myapp_students_old`;

CREATE TABLE `myapp_students_old` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `department` varchar(100) NOT NULL,
  `registernumber` varchar(100) NOT NULL,
  `gender` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `passout` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `LOGIN_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `myapp_students_old_LOGIN_id_bf965557` (`LOGIN_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `myapp_students_old` */

insert  into `myapp_students_old`(`id`,`name`,`email`,`department`,`registernumber`,`gender`,`phone`,`passout`,`status`,`photo`,`LOGIN_id`) values 
(1,'tcf','b@gmail.com','tvtvtv','ftct','female','3333333333','828','Active','old_student_1762530163628.jpg',3),
(2,'anmigha','abc@gmail.com','bba','Atatbca044','female','6876543210','2020','Active','old_student_1762752431692.jpg',6),
(3,'old test student','o@gmail.com','jsjsj','SJSJ','male','9876543210','2020','Active','old_student_1762858617104.jpg',8);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
