
CREATE TABLE surr.rol (
  name_rol varchar(50) NOT NULL,
  constraint rol_pk PRIMARY KEY  (name_rol),
  constraint rol_uk unique  (name_rol)
);

CREATE TABLE surr.user_ (
  id_user int(11) NOT NULL AUTO_INCREMENT,
  login varchar(50) NOT NULL,
  password varchar(60) NOT NULL,
  email varchar(254) NOT NULL,
  activated int(11),
  lang_key varchar(6) NOT NULL,
  image_url varchar(256) DEFAULT NULL,
  activation_key varchar(20) DEFAULT NULL,
  reset_key varchar(20) DEFAULT NULL,
  reset_date date DEFAULT NULL,
  constraint user_pk PRIMARY KEY  (id_user),
  constraint user_login_uk UNIQUE (login),
  constraint user_email_uk UNIQUE (email)
);

CREATE TABLE surr.user_authority (
  id_user int(10) NOT NULL AUTO_INCREMENT,
  name_rol varchar(50) NOT NULL,
  constraint user_authority_pk PRIMARY KEY (id_user,name_rol),
  CONSTRAINT id_user_fk FOREIGN KEY (id_user) REFERENCES user_ (id_user),
  CONSTRAINT name_rol_fk FOREIGN KEY (name_rol) REFERENCES rol (name_rol)
);

CREATE TABLE surr.document_type (
  id_document_type int(10) NOT NULL AUTO_INCREMENT,
  initial_doc_type varchar(10) NOT NULL,
  document_name varchar(100) NOT NULL,
  status varchar(40) NOT NULL,
  constraint document_type_pk PRIMARY KEY (id_document_type),
  constraint initial_doc_type_uk UNIQUE  (initial_doc_type),
  constraint document_name_uk UNIQUE  (document_name)
) ;


CREATE TABLE surr.customer (
  id_customer int(10) NOT NULL AUTO_INCREMENT,
  id_document_type int(10) NOT NULL,
  document_number varchar(50) NOT NULL,
  id_user int(10) NOT NULL,
  first_name varchar(50) NOT NULL,
  second_name varchar(50) DEFAULT NULL,
  first_last_name varchar(50) NOT NULL,
  second_last_name varchar(50) DEFAULT NULL,
  PRIMARY KEY customer_pk(id_customer),
  UNIQUE KEY customer_comp_uk (id_document_type,document_number),
  UNIQUE KEY customer_uk (id_user),
  CONSTRAINT customer_id_user_fk FOREIGN KEY (id_user) REFERENCES user_ (id_user),
  CONSTRAINT id_document_fk FOREIGN KEY (id_document_type) REFERENCES document_type (id_document_type)
);

CREATE TABLE surr.instructor (
  id_instructor int(10) NOT NULL AUTO_INCREMENT,
  id_customer int(10) NOT NULL,
  status varchar(40) NOT NULL,
  PRIMARY KEY (id_instructor),
  UNIQUE KEY instructor_uk (id_customer),
  CONSTRAINT instructor_id_customer_fk FOREIGN KEY (id_customer) REFERENCES customer (id_customer)
);

CREATE TABLE surr.area (
  id_area int(10) NOT NULL AUTO_INCREMENT,
  area_name varchar(40) NOT NULL,
  status varchar(40) NOT NULL,
  url_logo varchar(100) DEFAULT NULL,
  PRIMARY KEY (id_area),
  UNIQUE KEY area_uk (area_name)
);

CREATE TABLE surr.instructor_area (
  id_area_instructor int(10) NOT NULL AUTO_INCREMENT,
  id_instructor int(10) NOT NULL,
  id_area int(10) NOT NULL,
  status varchar(40) NOT NULL,
  PRIMARY KEY (id_area_instructor),
  UNIQUE KEY instructor_area_uk (id_instructor,id_area),
  KEY intructor_area_areafk (id_area),
  CONSTRAINT intructor_area_areafk FOREIGN KEY (id_area) REFERENCES area (id_area),
  CONSTRAINT intructor_area_intructorfk FOREIGN KEY (id_instructor) REFERENCES instructor (id_instructor)
);

CREATE TABLE surr.course_status (
  id_course_status int(10) NOT NULL AUTO_INCREMENT,
  status_name varchar(20) NOT NULL,
  status tinyint(3) NOT NULL,
  PRIMARY KEY (id_course_status),
  UNIQUE KEY course_status_uk (status_name)
);


create table surr.formation_level (
id_formation_level integer(10) not null auto_increment,
level varchar (40) not null,
status varchar (40) not null,
primary key (id_formation_level),
unique key formation_level_uk (level)
);
create table surr.daytime (
id_daytime integer (10) not null auto_increment,
initial_daytime varchar (20) not null,
daytime_name varchar (40) not null,
description varchar (100) not null,
image_url varchar (1000),
status varchar (40) not null,
primary key (id_daytime),
unique key initial_daytime_uk (initial_daytime),
unique key daytime_name_uk (daytime_name)
);

create table surr.trimester(
id_trimester integer (10) not null auto_increment,
trimester_name varchar(40) not null,
id_daytime integer(10) not null,
id_formation_level integer(10) not null,
status varchar (40)not null,
primary key (id_trimester),
constraint trimester_uk unique (trimester_name,id_daytime,id_formation_level),
constraint daytime_trimester_fk foreign key (id_daytime) references daytime(id_daytime),
constraint formation_level_trimester_fk foreign key (id_formation_level) references formation_level(id_formation_level)
);



create table surr.program(
id_program integer (10) not null auto_increment,
code varchar (50) not null,
version varchar (40) not null,
name varchar (5000) not null,
program_initial varchar (40) not null,
status varchar (40) not null,
id_formation_level integer (10) not null,
primary key (id_program),
constraint program_uk unique (code, version),
constraint formation_program_fk foreign key (id_formation_level) references formation_level (id_formation_level)
);

create table surr.course (
id_course integer (10) not null auto_increment,
id_course_status integer (10) not null,
id_program integer (10) not null,
course_number varchar (100) not null,
start_date date not null,
finish_date date not null,
route varchar (40) not null,
id_daytime integer (10) not null,
primary key (id_course),
constraint course_status_fk foreign key (id_course_status) references course_status (id_course_status),
constraint daytime_id_fk foreign key (id_daytime) references daytime (id_daytime),
constraint program_course_fk foreign key (id_program) references program(id_program),
unique course_number_uk (course_number)
);
create table surr.course_has_trimester (
id_course_has_trimester integer(10) not null auto_increment,
id_course integer(10) not null,
id_trimester integer (10) not null,
primary key (id_course_has_trimester),
constraint course_fk foreign key (id_course) references course(id_course),
constraint trimester_fk foreign key (id_trimester) references trimester(id_trimester),
constraint course_has_trimester_uk unique (id_course,id_trimester)
);

create table surr.competence(
id_competence integer (10) not null auto_increment,
id_program integer (10) not null,
competence_code varchar (50) not null,
denomination varchar (1000) not null,
primary key (id_competence) ,
constraint competence_uk unique (id_program,competence_code),
constraint program_competence_fk foreign key (id_program) references program(id_program)
);


create table surr.learning_result (
id_learning_result integer(10) not null auto_increment,
result_code varchar (60) not null,
id_competence integer (10) not null,
denomination varchar (1000) not null,
primary key (id_learning_result),
constraint learning_result_uk unique (result_code, id_competence),
constraint Competence_learn foreign key (id_competence) references competence (id_competence)
);

create table surr.seen_results (
id_seen_results integer (10) not null auto_increment,
id_course_has_trimester integer (10) not null,
id_learning_result integer (10) not null,
primary key (id_seen_results),
constraint seen_results_uk unique (id_course_has_trimester,id_learning_result),
constraint course_seen_fk foreign key (id_course_has_trimester) references course_has_trimester(id_course_has_trimester),
constraint learning_seen_fk foreign key (id_learning_result) references learning_result(id_learning_result)
);

create table surr.planning(
id_planning integer (10) not null auto_increment,
planning_code varchar (50) not null,
planning_date date not null,
status varchar (40) not null,
primary key (id_planning),
unique key planning_uk (planning_code)
);

create table surr.trimester_planning(
id_trimester_planning integer(10) not null auto_increment,
id_trimester int(10) not null,
id_learning_result int (10) not null,
id_planning int (10) not null,
primary key (id_trimester_planning),
constraint trimester_planning_uk unique(id_trimester,id_learning_result,id_planning),
constraint planning_trimester_fk foreign key (id_planning) references planning(id_planning),
constraint id_learning_trimester_fk foreign key (id_learning_result) references learning_result(id_learning_result),
constraint id_trimester_trimesterplan_fk foreign key (id_trimester) references trimester(id_trimester) 
);

create table surr.project(
id_project integer(10) not null auto_increment,
project_code varchar(40) not null,
 name varchar(500) not null,
 status varchar(40) not null,
 id_program integer(10) not null,
 primary key (id_project) ,
 unique key project_uk (project_code),
 constraint id_program_proj_fk foreign key (id_program) references program(id_program) 
);

create table surr.phase(
id_phase integer(10) not null auto_increment,
id_project integer(10) not null,
name varchar(40) not null,
status varchar(40) not null,
primary key (id_phase),
constraint phase_uk unique (id_project, name),
constraint id_phase_project_fk foreign key (id_project) references project(id_project)
);

create table surr.project_activity(
id_project_activity integer(10) not null auto_increment,
id_phase integer(10) not null,
number integer(10) not null,
description varchar(400) not null,
status varchar(40) not null,
primary key (id_project_activity),
constraint project_activity_uk unique (id_phase, number),
constraint id_phase_fk foreign key (id_phase) references phase(id_phase)
);

create table surr.planning_activity(
id_planning_activity integer(10) not null auto_increment,
id_trimester_planning integer(10) not null,
id_project_activity integer(10) not null, 
primary key (id_planning_activity),
constraint id_trimester_planning_fk foreign key (id_trimester_planning) references trimester_planning(id_trimester_planning),
constraint id_project_activity_fk foreign key (id_project_activity) references project_activity(id_project_activity),
constraint planning_activity_uk unique (id_trimester_planning,id_project_activity)
);

create table surr.environment_type(
id_environment_type integer(10) not null auto_increment,
type varchar(50) not null,
description varchar(100) not null,
status varchar(40) not null,
primary key (id_environment_type),
unique key environment_uk (type)
);

create table surr.branch(
id_branch integer(10) not null auto_increment,
branch_name varchar(50) not null,
address varchar(400) not null,
status varchar(40) not null,
primary key(id_branch),
unique key branch_uk (branch_name)
);

create table surr.environment(
id_environment integer(10) not null auto_increment,
id_branch integer(10) not null,
environment_number varchar(50) not null,
description varchar(1000) not null,
status varchar(40) not null,
limitation varchar(60) not null,
id_environment_type integer(10) not null,
primary key(id_environment),
constraint environment_uk unique (id_branch,environment_number),
constraint id_branch_fk foreign key (id_branch) references branch(id_branch),
constraint id_environment_type_fk foreign key (id_environment_type) references environment_type(id_environment_type)
);

create table surr.environment_limitation(
id_environment_limitation integer(10) not null auto_increment,
id_learning_result integer (10) not null,
id_environment integer(10) not null,
primary key(id_environment_limitation),
constraint environment_limitation_uk unique (id_learning_result,id_environment),
constraint environment_id_learning_fk foreign key (id_learning_result) references learning_result(id_learning_result),
constraint id_environment_fk foreign key (id_environment) references environment(id_environment)
);

create table surr.year(
id_year integer(10) not null auto_increment,
year_number integer(11) not null,
status varchar(40) not null,
primary key (id_year),
unique key year_number_uk (year_number) 
);

create table surr.vinculation(
id_vinculation integer(10) not null auto_increment,
vinculation_type varchar(40) not null,
hours int(10) not null,
status varchar(40) not null,
primary key (id_vinculation),
unique key vinculation_type_uk (vinculation_type)
);

create table surr.instructor_vinculation(
id_instructor_vinculation int(10) not null auto_increment,
id_year int(10) not null,
start_date date not null,
finish_date date not null,
id_vinculation int(10) not null,
id_instructor int(10) not null,
primary key (id_instructor_vinculation),
constraint instructor_vinculation_uk unique (id_year, start_date, finish_date, id_vinculation, id_instructor), 
constraint id_year_fk foreign key (id_year) references year(id_year),
constraint id_vinculation_fk foreign key (id_vinculation) references vinculation(id_vinculation),
constraint id_instructor_fk foreign key (id_instructor) references instructor(id_instructor)
);

create table surr.competence_availability(
id_competence_availability int(10) not null auto_increment,
id_competence int(10) not null,
id_instructor_vinculation int(11) not null,
primary key (id_competence_availability),
constraint competence_availability_uk unique (id_competence, id_instructor_vinculation),
constraint id_competence_fk foreign key (id_competence) references competence(id_competence),
constraint id_instructor_vinculation_fk foreign key (id_instructor_vinculation) references instructor_vinculation(id_instructor_vinculation)
);

create table surr.day(
id_day int(10) not null auto_increment,
dayname varchar(40) not null,
status varchar(40) not null,
primary key (id_day),
unique key dayname_uk (dayname)
);

create table surr.instructor_daytime(
id_instructor_daytime int(11) not null auto_increment,
daytime_name varchar(80) not null,
description varchar(200) not null,
status varchar(40) not null,
primary key (id_instructor_daytime),
unique key daytime_name_uk (daytime_name)
);

create table surr.daytime_day(
id_daytime_day int(10) not null auto_increment,
id_instructor_daytime int(10) not null,
id_day int(10) not null,
start_time int(11) not null,
finish_time int(11) not null,
primary key (id_daytime_day),
constraint daytime_uk unique (id_instructor_daytime, id_day, start_time, finish_time),
constraint id_instructor_daytime_fk foreign key (id_instructor_daytime) references instructor_daytime(id_instructor_daytime),
constraint id_day_fk foreign key (id_day) references day(id_day)
);

create table surr.schedule_availability(
id int(10) not null auto_increment,
id_instructor_vinculation int(11) not null,
id_instructor_daytime int(11) not null,
primary key (id),
constraint schedule_availability_uk unique (id_instructor_vinculation, id_instructor_daytime),
constraint id_instructor_vinculat_fk foreign key (id_instructor_vinculation) references instructor_vinculation(id_instructor_vinculation),
constraint id_instructor_dtime_fk foreign key (id_instructor_daytime) references instructor_daytime(id_instructor_daytime) 
);

create table surr.modality(
id_modality int(10) not null auto_increment,
modality_name varchar(40) not null,
colour varchar(50) not null,
status varchar(40) not null,
primary key (id_modality),
unique key modality_name_uk (modality_name)
);

create table surr.valid_trimester(
id_valid_trimester integer(10) not null auto_increment,
id_year int(10) not null,
scheduled_trimester int(10) not null,
start_date date not null,
finish_date date not null,
status varchar(40) not null,
primary key (id_valid_trimester),
constraint id_year_valid_fk foreign key (id_year) references year(id_year),
constraint valid_trimester_uk unique (id_year, scheduled_trimester)
);

create table surr.schedule_version(
id_schedule_version int(10) not null auto_increment,
version_number varchar(40) not null,
id_valid_trimester int(10) not null,
status varchar(40) not null,
primary key (id_schedule_version),
constraint id_valid_trimester_fk foreign key (id_valid_trimester) references valid_trimester(id_valid_trimester),
constraint schedule_version_uk unique (version_number,id_valid_trimester)
);

create table surr.schedule(
id_schedule int(10) not null auto_increment,
start_time time not null,
id_instructor int(10) not null,
id_course_has_trimester int(10) not null,
id_day int(10) not null,
id_environment int(10) not null,
id_schedule_version int(10) not null,
finish_time time not null,
id_modality int(10) not null,
primary key (id_schedule),
constraint id_instru_fk foreign key (id_instructor) references instructor(id_instructor),
constraint id_course_has_trimester_fk foreign key (id_course_has_trimester) references course_has_trimester(id_course_has_trimester),
constraint id_day_schedule_fk foreign key (id_day) references day(id_day),
constraint id_environ_fk foreign key (id_environment) references environment(id_environment),
constraint id_schedule_version_fk foreign key (id_schedule_version) references schedule_version(id_schedule_version),
constraint id_modality_fk foreign key (id_modality) references modality(id_modality), 
constraint schedule_uk unique (start_time, id_instructor, id_course_has_trimester, id_day, id_environment, id_schedule_version)
);