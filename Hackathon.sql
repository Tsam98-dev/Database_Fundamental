-- drop table
DROP TABLE Participant CASCADE CONSTRAINTS;
DROP TABLE Team CASCADE CONSTRAINTS;
DROP TABLE TeamMember CASCADE CONSTRAINTS;
DROP TABLE Projects CASCADE CONSTRAINTS;
DROP TABLE Judge CASCADE CONSTRAINTS;
DROP TABLE Evaluations CASCADE CONSTRAINTS;
DROP TABLE Sessions CASCADE CONSTRAINTS;
DROP TABLE Mentor CASCADE CONSTRAINTS;
DROP TABLE Session_Attendance CASCADE CONSTRAINTS;
DROP TABLE Workshop_Attendance CASCADE CONSTRAINTS;
DROP TABLE Mentor_Attendance CASCADE CONSTRAINTS;
DROP TABLE Prize CASCADE CONSTRAINTS;

ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD';
ALTER SESSION SET NLS_TIMESTAMP_FORMAT = 'YYYY-MM-DD HH24:MI:SS';
-- this hackathon will be start in 2025-08-01 and register due date will 1 month before

CREATE TABLE Participant (
    participant_id char(4) primary key,
    name varchar2(100) not null,
    email varchar2(100) not null check (email like '%@%.%'),
    university varchar2(100),
    registration_date date check (registration_date < to_date('2025-07-01','YYYY-MM-DD')),
    phone_number varchar2(20) unique
);

CREATE TABLE Judge (
    judge_id char(4) primary key,
    judge_name varchar2(100) not null,
    email varchar2(100) not null check (email like '%@%.%'),
    expertise_area varchar2(50),
    organization varchar2(100),
    phone_number varchar2(20) unique
);

CREATE TABLE Sessions (
    session_id char(4) primary key,
    title varchar2(50) not null,
    speaker_name varchar2(100),
    topic varchar2(50),
    location varchar2(50),
    session_date date,
    start_time timestamp,
    durations number check (durations between 15 and 180)
);

CREATE TABLE Mentor (
    mentor_id CHAR(4) primary key,
    mentor_name VARCHAR2(100) not null,
    expertise_area VARCHAR2(100),
    phone_number VARCHAR2(20) unique,
    email VARCHAR2(100) not null check (email like '%@%.%')
);

CREATE TABLE Team (
    team_id char(4) primary key,
    mentor_id CHAR(4),
    team_name varchar2(100) not null,
    team_size numeric check (team_size between 2 and 5),
    creation_date date,
    foreign key (mentor_id) references Mentor(mentor_id)
);

CREATE TABLE TeamMember (
    team_id char(4),
    participant_id char(4),
    role varchar2(6) check (role in ('Leader','Member')),
    role_in_team varchar2(50),
    primary key (team_id,participant_id),
    foreign key (team_id) references Team(team_id),
    foreign key (participant_id) references Participant(participant_id)
);

CREATE TABLE Projects (
    project_id char(4) primary key,
    team_id char(4) unique,
    category varchar2(50),
    project_title varchar2(50) not null,
    description varchar2(500),
    submission_date date,
    status varchar2(20) check (status in ('submitted','draft','disqualified')),
    foreign key (team_id) references Team(team_id)
);

CREATE TABLE Evaluations (
    evaluation_id char(4) primary key,
    project_id char(4),
    judge_id char(4),
    score numeric check (score between 0 and 100),
    comments varchar2(500),
    foreign key (project_id) references Projects(project_id),
    foreign key (judge_id) references Judge(judge_id)
);

CREATE TABLE Session_Attendance (
    session_id char(4),
    judge_id char(4),
    attendance_time timestamp,
    primary key (session_id, judge_id),
    foreign key (session_id) references Sessions(session_id),
    foreign key (judge_id) references Judge(judge_id)
);

CREATE TABLE Workshop_Attendance (
    session_id char(4),
    participant_id char(4),
    attendance_time timestamp,
    PRIMARY KEY (session_id, participant_id),
    FOREIGN KEY (session_id) REFERENCES Sessions(session_id),
    FOREIGN KEY (participant_id) REFERENCES Participant(participant_id)
);

CREATE TABLE Mentor_Attendance (
    session_id char(4),
    mentor_id char(4),
    attendance_time timestamp,
    primary key (session_id, mentor_id),
    foreign key (session_id) references Sessions(session_id),
    foreign key (mentor_id) references Mentor(mentor_id)
);

CREATE TABLE Prize (
    prize_id char(4) primary key,
    project_id char(4),
    prize_name varchar2(50) not null,
    category varchar2(50),
    amount numeric,
    award_date date,
    foreign key (project_id) references Projects(project_id)
);

-- insert participant data
INSERT INTO Participant VALUES ('P001','Tan Wei Jie','wei.jie.tan@gmail.com','Universiti Malaya',TO_DATE('2025-04-15','YYYY-MM-DD'),'012-3815500');
INSERT INTO Participant VALUES ('P002','Ahmad Zulkifli','ahmad.zulkifli04@gmail.com','Universiti Malaya',TO_DATE('2025-04-15','YYYY-MM-DD'),'013-7824510');
INSERT INTO Participant VALUES ('P003','Arvind Raj','arvind.raj77@gmail.com','UCSI University',TO_DATE('2025-05-10','YYYY-MM-DD'),'017-9456123');
INSERT INTO Participant VALUES ('P004','Nur Aisyah Binti Ramli','aisyah.ramli2025@gmail.com','UCSI University',TO_DATE('2025-05-10','YYYY-MM-DD'),'018-3298745');
INSERT INTO Participant VALUES ('P005','Muhammad Danial Hakim','danial.hakim19@gmail.com','UCSI University',TO_DATE('2025-05-10','YYYY-MM-DD'),'019-8854321');
INSERT INTO Participant VALUES ('P006','Lim Mei Ling','mei.ling.lim88@outlook.com','UTAR',TO_DATE('2025-05-13','YYYY-MM-DD'),'011-6293847');
INSERT INTO Participant VALUES ('P007','Kavitha Kumari','kavitha.kumari95@outlook.com','UTAR',TO_DATE('2025-05-13','YYYY-MM-DD'),'012-5567432');
INSERT INTO Participant VALUES ('P008','Harish Kumar','harish.kumar22@gmail.com','Sunway University',TO_DATE('2025-05-24','YYYY-MM-DD'),'013-9988776');
INSERT INTO Participant VALUES ('P009','Preeti Narayan','preeti.narayan05@gmail.com','Sunway University',TO_DATE('2025-05-24','YYYY-MM-DD'),'017-3344556');
INSERT INTO Participant VALUES ('P010','Lee Kah Seng','kah.seng.lee23@gmail.com','Sunway University',TO_DATE('2025-05-24','YYYY-MM-DD'),'018-7766554');
INSERT INTO Participant VALUES ('P011','Cheong Kai Jun','kaijun.cheong92@gmail.com','Sunway University',TO_DATE('2025-05-24','YYYY-MM-DD'),'019-4455667');
INSERT INTO Participant VALUES ('P012','Siti Nurfatin Binti Mohd','nurfatin.mohd98@outlook.com','Universiti Teknologi Petronas',TO_DATE('2025-05-31','YYYY-MM-DD'),'011-8899775');
INSERT INTO Participant VALUES ('P013','Aiman Hafizi','aiman.hafizi01@gmail.com','Universiti Teknologi Petronas',TO_DATE('2025-05-31','YYYY-MM-DD'),'012-1234567');
INSERT INTO Participant VALUES ('P014','Haziq Bin Azman','haziq.azman17@gmail.com','Universiti Teknologi Petronas',TO_DATE('2025-05-31','YYYY-MM-DD'),'013-3456789');
INSERT INTO Participant VALUES ('P015','Suresh Manikam','suresh.manikam33@gmail.com','Universiti Teknologi Petronas',TO_DATE('2025-05-31','YYYY-MM-DD'),'018-6789345');
INSERT INTO Participant VALUES ('P016','Deepa Rani','deepa.rani20@outlook.com','Universiti Teknologi Petronas',TO_DATE('2025-05-31','YYYY-MM-DD'),'019-7766882');
INSERT INTO Participant VALUES ('P017','Ravi Chandran','ravi.chandran84@gmail.com','Monash University Malaysia',TO_DATE('2025-06-03','YYYY-MM-DD'),'011-9988443');
INSERT INTO Participant VALUES ('P018','Farah Syakirah','farah.syakirah11@gmail.com','Monash University Malaysia',TO_DATE('2025-06-03','YYYY-MM-DD'),'012-8822991');
INSERT INTO Participant VALUES ('P019','Ng Xin Yi','xin.yi.ng02@gmail.com','Monash University Malaysia',TO_DATE('2025-06-03','YYYY-MM-DD'),'013-3344662');
INSERT INTO Participant VALUES ('P020','Chua Jia Hao','jiahao.chua16@gmail.com','Taylor''s University',TO_DATE('2025-06-06','YYYY-MM-DD'),'017-1122334');
INSERT INTO Participant VALUES ('P021','Goh Li Wei','liwei.goh77@outlook.com','Taylor''s University',TO_DATE('2025-06-06','YYYY-MM-DD'),'018-4477885');
INSERT INTO Participant VALUES ('P022','Wong Zhi Hao','zhihao.wong08@gmail.com','Taylor''s University',TO_DATE('2025-06-06','YYYY-MM-DD'),'019-6655774');
INSERT INTO Participant VALUES ('P023','Shalini Devi','shalini.devi87@gmail.com','Taylor''s University',TO_DATE('2025-06-06','YYYY-MM-DD'),'011-3214567');
INSERT INTO Participant VALUES ('P024','Izzat Bin Rahman','izzat.rahman03@outlook.com','APU',TO_DATE('2025-06-17','YYYY-MM-DD'),'012-7348990');
INSERT INTO Participant VALUES ('P025','Chan Hui Min','hui.min.chan01@gmail.com','APU',TO_DATE('2025-06-17','YYYY-MM-DD'),'013-9988122');
INSERT INTO Participant VALUES ('P026','Nabila Batrisyia','nabila.batrisyia22@gmail.com','APU',TO_DATE('2025-06-17','YYYY-MM-DD'),'017-7766123');
INSERT INTO Participant VALUES ('P027','Afiqah Binti Salleh','afiqah.salleh14@gmail.com','APU',TO_DATE('2025-06-17','YYYY-MM-DD'),'018-3002457');
INSERT INTO Participant VALUES ('P028','Khairul Amirin','khairul.amirin06@gmail.com','APU',TO_DATE('2025-06-17','YYYY-MM-DD'),'019-8098771');
INSERT INTO Participant VALUES ('P029','Prakash Kannan','prakash.kannan101@outlook.com','HELP University',TO_DATE('2025-06-30','YYYY-MM-DD'),'011-6789234');
INSERT INTO Participant VALUES ('P030','Anand Krishnan','anand.krishnan55@gmail.com','HELP University',TO_DATE('2025-06-30','YYYY-MM-DD'),'012-9091221');
INSERT INTO Participant VALUES ('P031','Yeo Sze Ying','sze.ying.yeo99@outlook.com','HELP University',TO_DATE('2025-06-30','YYYY-MM-DD'),'017-5678123');
INSERT INTO Participant VALUES ('P032','Liew Jun Xiang','junxiang.liew88@gmail.com','HELP University',TO_DATE('2025-06-30','YYYY-MM-DD'),'013-7878543');

-- insert judge data
INSERT INTO Judge VALUES ('J001','Prof. Lim Siew Yee','lim.siewyee@um.edu.my','Financial Technology','Universiti Malaya','014-1234567');
INSERT INTO Judge VALUES ('J002','Ir.Ahmad Firdaus','ahmad.firdaus@ctc.gov.my','Education Technology','Cyberjaya Tech Council','016-8765432');
INSERT INTO Judge VALUES ('J003','Dr. Kavitha Mogan','kavitha.mogan@sunway.edu.my','Healthcare IT','Sunway University','015-3344556');
INSERT INTO Judge VALUES ('J004','Mr. Ahmad Zainal','ahmad.zainal@mara.edu.my','Education Techonology','Mara Digital Academy','018-8899001');
INSERT INTO Judge VALUES ('J005','Ms. Aisha Rahim','aisha.rahim@mdec.my','Healthcare IT','MDEC Innovation Panel','017-9900887');
INSERT INTO Judge VALUES ('J006','Dr. Rajan Arumugam','rajan.arumugam@taylors.edu.my','Financial Technology','Taylor’s University','016-2200441');

-- insert sessions data
INSERT INTO Sessions VALUES ('S001', 'Opening Ceremony', 'Prof. Lim Siew Yee', 'Hackathon Overview', 'Main Hall A', TO_DATE('2025-08-01', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60);
INSERT INTO Sessions VALUES ('S002', 'Icebreaker & Team Briefing', 'Ms. Aisha Rahim', 'Team Building', 'Room 101', TO_DATE('2025-08-01', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-01 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), 45);
INSERT INTO Sessions VALUES ('S003', 'Ideation & Planning', 'Dr. Kavitha Mogan', 'Design Thinking', 'Room 102', TO_DATE('2025-08-01', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 90);
INSERT INTO Sessions VALUES ('S004', 'Web Dev Workshop', 'Mr. Ahmad Zainal', 'Frontend Skills', 'Lab 1', TO_DATE('2025-08-02', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 90);
INSERT INTO Sessions VALUES ('S005', 'UI/UX Tips Session', 'Ms. Aisha Rahim', 'User Interface Design', 'Room 202', TO_DATE('2025-08-02', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'), 60);
INSERT INTO Sessions VALUES ('S006', 'Mentor Walkthrough', 'All Judges', 'Project Feedback', 'All Rooms', TO_DATE('2025-08-02', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-02 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60);
INSERT INTO Sessions VALUES ('S007', 'Pitch Practice', 'Dr. Rajan Arumugam', 'Presentation Skills', 'Room 301', TO_DATE('2025-08-03', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 75);
INSERT INTO Sessions VALUES ('S008', 'Final Presentations', 'All Teams', 'Project Demos', 'Main Hall B', TO_DATE('2025-08-03', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-03 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 120);
INSERT INTO Sessions VALUES ('S009', 'Closing Ceremony', 'Dr. Rajan Arumugam', 'Wrap-up', 'Main Hall A', TO_DATE('2025-08-03', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-03 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60);
INSERT INTO Sessions VALUES ('S010', 'Award Announcement', 'Panel of Judges', 'Prize Giving', 'Main Hall A', TO_DATE('2025-08-03', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-08-03 16:15:00', 'YYYY-MM-DD HH24:MI:SS'), 30);

-- insert mentor data
INSERT INTO Mentor VALUES ('M001', 'Mr. Adrian Lee', 'FinTech', '012-3456789', 'adrian.lee@finmentor.com');
INSERT INTO Mentor VALUES ('M002', 'Ms. Shalini Devi', 'HealthTech', '013-9988776', 'shalini.devi@healthguide.org');
INSERT INTO Mentor VALUES ('M003', 'Dr. Tan Wei Ling', 'EduTech', '014-2233445', 'wei.ling.tan@eduexperts.com');

-- insert team data
INSERT INTO Team VALUES ('T001','M001','Everyday Bug',2,TO_DATE('2025-04-15','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T002','M002','While True Hack',3,TO_DATE('2025-05-10','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T003','M003','Error Everyday',2,TO_DATE('2025-05-13','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T004','M002','Commit & Pray',4,TO_DATE('2025-05-24','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T005','M003','Debug Everyday',5,TO_DATE('2025-05-31','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T006','M001','Infinite Loops',3,TO_DATE('2025-06-03','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T007','M001','Stack Overflowers',4,TO_DATE('2025-06-06','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T008','M002','Syntax Terrors',5,TO_DATE('2025-06-17','YYYY-MM-DD'));
INSERT INTO Team VALUES ('T009','M003','404 Not Found',4,TO_DATE('2025-06-30','YYYY-MM-DD'));

-- insert team member data
INSERT INTO TeamMember VALUES ('T001','P001','Leader','Full Stack Developer');
INSERT INTO TeamMember VALUES ('T001','P002','Member','Frontend Developer');
INSERT INTO TeamMember VALUES ('T002','P003','Leader','Frontend Developer');
INSERT INTO TeamMember VALUES ('T002','P004','Member','Backend Developer');
INSERT INTO TeamMember VALUES ('T002','P005','Member','UI/UX Designer');
INSERT INTO TeamMember VALUES ('T003','P006','Leader','Full Stack Developer');
INSERT INTO TeamMember VALUES ('T003','P007','Member','Frontend Developer');
INSERT INTO TeamMember VALUES ('T004','P008','Leader','Backend Developer');
INSERT INTO TeamMember VALUES ('T004','P009','Member','Frontend Developer');
INSERT INTO TeamMember VALUES ('T004','P010','Member','Backend Developer');
INSERT INTO TeamMember VALUES ('T004','P011','Member','Pitch Presenter');
INSERT INTO TeamMember VALUES ('T005','P012','Leader','Data Analyst');
INSERT INTO TeamMember VALUES ('T005','P013','Member','Full Stack Developer');
INSERT INTO TeamMember VALUES ('T005','P014','Member','UI/UX Designer');
INSERT INTO TeamMember VALUES ('T005','P015','Member','Data Analyst');
INSERT INTO TeamMember VALUES ('T005','P016','Member','Researcher');
INSERT INTO TeamMember VALUES ('T006','P017','Leader','System Architect');
INSERT INTO TeamMember VALUES ('T006','P018','Member','Backend Developer');
INSERT INTO TeamMember VALUES ('T006','P019','Member','UI/UX Designer');
INSERT INTO TeamMember VALUES ('T007','P020','Leader','Data Analyst');
INSERT INTO TeamMember VALUES ('T007','P021','Member','Frontend Developer');
INSERT INTO TeamMember VALUES ('T007','P022','Member','Backend Developer');
INSERT INTO TeamMember VALUES ('T007','P023','Member','Pitch Presenter');
INSERT INTO TeamMember VALUES ('T008','P024','Leader','Backend Developer');
INSERT INTO TeamMember VALUES ('T008','P025','Member','Full Stack Developer');
INSERT INTO TeamMember VALUES ('T008','P026','Member','UI/UX Designer');
INSERT INTO TeamMember VALUES ('T008','P027','Member','Data Analyst');
INSERT INTO TeamMember VALUES ('T008','P028','Member','Researcher');
INSERT INTO TeamMember VALUES ('T009','P029','Leader','Data Analyst');
INSERT INTO TeamMember VALUES ('T009','P030','Member','Frontend Developer');
INSERT INTO TeamMember VALUES ('T009','P031','Member','Backend Developer');
INSERT INTO TeamMember VALUES ('T009','P032','Member','Pitch Presenter');

-- insert projects data
INSERT INTO Projects VALUES ('PJ01', 'T001', 'FinTech','Financial Saver', 'A mobile app to track personal finance and encourage saving habits among youth.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ02', 'T002',  'HealthTech','Medical Connect','A platform to connect patients with healthcare professionals for online consultations.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ03', 'T003', 'EduTech', 'Education Smart','An AI-powered learning system that customizes study paths based on student performance.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ04', 'T004', 'HealthTech', 'Health Buddy','A chatbot-based assistant providing health tips and medication reminders.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ05', 'T005', 'EduTech', 'Study Link','A collaborative platform for university students to find group study partners and events.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ06', 'T006',  'FinTech','Green Finance','A gamified app promoting sustainability through eco-saving goals and green rewards.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ07', 'T007',  'FinTech','Park Ease','A smart parking solution using IoT to guide drivers to available spaces.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ08', 'T008',  'HealthTech','Safe Ride','A healthtech safety monitoring system for public transport passengers.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');
INSERT INTO Projects VALUES ('PJ09', 'T009',  'EduTech','Education Bridge','A virtual classroom assistant to support accessible learning for students with disabilities.', TO_DATE('2025-08-03', 'YYYY-MM-DD'), 'submitted');

-- insert evaluation data
INSERT INTO Evaluations VALUES ('E001', 'PJ01', 'J001', 85, 'Well-structured financial planning interface.');
INSERT INTO Evaluations VALUES ('E002', 'PJ01', 'J006', 88, 'Engaging gamification and clear purpose.');
INSERT INTO Evaluations VALUES ('E003', 'PJ02', 'J003', 90, 'Strong application of health consultation features.');
INSERT INTO Evaluations VALUES ('E004', 'PJ02', 'J005', 84, 'Useful real-time interaction model.');
INSERT INTO Evaluations VALUES ('E005', 'PJ03', 'J002', 87, 'Excellent use of AI in educational pathways.');
INSERT INTO Evaluations VALUES ('E006', 'PJ03', 'J004', 80, 'Clear logic but UI could be enhanced.');
INSERT INTO Evaluations VALUES ('E007', 'PJ04', 'J003', 82, 'Effective use of chatbot with relevant guidance.');
INSERT INTO Evaluations VALUES ('E008', 'PJ04', 'J005', 86, 'Simple but impactful for elderly patients.');
INSERT INTO Evaluations VALUES ('E009', 'PJ05', 'J002', 88, 'Encourages great collaboration among peers.');
INSERT INTO Evaluations VALUES ('E010', 'PJ05', 'J004', 90, 'Strong UX and smooth integration.');
INSERT INTO Evaluations VALUES ('E011', 'PJ06', 'J001', 84, 'Creative eco-finance challenges.');
INSERT INTO Evaluations VALUES ('E012', 'PJ06', 'J006', 79, 'Idea is strong but needs more financial depth.');
INSERT INTO Evaluations VALUES ('E013', 'PJ07', 'J001', 85, 'Real-time data usage is efficient.');
INSERT INTO Evaluations VALUES ('E014', 'PJ07', 'J006', 87, 'Very practical for urban areas.');
INSERT INTO Evaluations VALUES ('E015', 'PJ08', 'J003', 83, 'Strong safety integration.');
INSERT INTO Evaluations VALUES ('E016', 'PJ08', 'J005', 80, 'Minor concerns on data privacy.');
INSERT INTO Evaluations VALUES ('E017', 'PJ09', 'J002', 91, 'Excellent accessibility focus.');
INSERT INTO Evaluations VALUES ('E018', 'PJ09', 'J004', 88, 'Strong technical presentation and support.');

-- insert session attendance data
INSERT INTO Session_Attendance VALUES ('S001', 'J001', TO_TIMESTAMP('2025-08-01 08:53:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S008', 'J001', TO_TIMESTAMP('2025-08-03 10:54:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S009', 'J001', TO_TIMESTAMP('2025-08-03 14:57:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S010', 'J001', TO_TIMESTAMP('2025-08-03 16:12:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S002', 'J002', TO_TIMESTAMP('2025-08-01 10:27:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S008', 'J002', TO_TIMESTAMP('2025-08-03 10:58:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S009', 'J002', TO_TIMESTAMP('2025-08-03 14:54:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S003', 'J003', TO_TIMESTAMP('2025-08-01 13:56:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S008', 'J003', TO_TIMESTAMP('2025-08-03 10:59:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S010', 'J003', TO_TIMESTAMP('2025-08-03 16:13:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S004', 'J004', TO_TIMESTAMP('2025-08-02 09:52:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S007', 'J004', TO_TIMESTAMP('2025-08-03 08:53:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S008', 'J004', TO_TIMESTAMP('2025-08-03 10:55:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S010', 'J004', TO_TIMESTAMP('2025-08-03 16:14:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S002', 'J005', TO_TIMESTAMP('2025-08-01 10:25:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S005', 'J005', TO_TIMESTAMP('2025-08-02 13:28:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S008', 'J005', TO_TIMESTAMP('2025-08-03 10:57:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S009', 'J005', TO_TIMESTAMP('2025-08-03 14:59:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S007', 'J006', TO_TIMESTAMP('2025-08-03 08:55:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S008', 'J006', TO_TIMESTAMP('2025-08-03 10:53:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S009', 'J006', TO_TIMESTAMP('2025-08-03 14:56:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Session_Attendance VALUES ('S010', 'J006', TO_TIMESTAMP('2025-08-03 16:13:00', 'YYYY-MM-DD HH24:MI:SS'));

-- insert workshop attendance data
INSERT INTO Workshop_Attendance VALUES ('S004', 'P002', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P003', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P005', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P007', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P009', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P018', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P019', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P021', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P024', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P025', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P030', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P010', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P015', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P026', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S004', 'P031', TO_TIMESTAMP('2025-08-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P001', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P004', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P005', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P006', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P008', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P013', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P014', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P016', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P019', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P021', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P022', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P023', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P026', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P017', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P020', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S005', 'P031', TO_TIMESTAMP('2025-08-02 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P011', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P012', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P016', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P023', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P027', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P028', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P029', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Workshop_Attendance VALUES ('S007', 'P032', TO_TIMESTAMP('2025-08-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));

-- insert mentor adttendance data
INSERT INTO Mentor_Attendance VALUES ('S006', 'M001', TO_TIMESTAMP('2025-08-02 15:55:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Mentor_Attendance VALUES ('S006', 'M002', TO_TIMESTAMP('2025-08-02 15:59:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO Mentor_Attendance VALUES ('S006', 'M003', TO_TIMESTAMP('2025-08-02 15:58:00', 'YYYY-MM-DD HH24:MI:SS'));

-- insert prize data
INSERT INTO Prize VALUES ('PR01', 'PJ09', 'Champion', 'EduTech', 3000, TO_DATE('2025-08-03', 'YYYY-MM-DD'));
INSERT INTO Prize VALUES ('PR02', 'PJ05', '1st Runner-Up', 'EduTech', 2000, TO_DATE('2025-08-03', 'YYYY-MM-DD'));
INSERT INTO Prize VALUES ('PR03', 'PJ02', '2nd Runner-Up', 'HealthTech', 1500, TO_DATE('2025-08-03', 'YYYY-MM-DD'));
INSERT INTO Prize VALUES ('PR04', 'PJ08', 'Best Safety Innovation', 'HealthTech', 1000, TO_DATE('2025-08-03', 'YYYY-MM-DD'));
INSERT INTO Prize VALUES ('PR05', 'PJ06', 'Most Sustainable Concept', 'FinTech', 1000, TO_DATE('2025-08-03', 'YYYY-MM-DD'));
INSERT INTO Prize VALUES ('PR06', 'PJ04', 'Best Chatbot Integration', 'HealthTech', 1000, TO_DATE('2025-08-03', 'YYYY-MM-DD'));

-- show all table
SELECT * FROM Participant;
SELECT * FROM Team;
SELECT * FROM Projects;
SELECT * FROM Judge;
SELECT * FROM Evaluations;
SELECT * FROM Sessions;
SELECT * FROM Mentor;
SELECT * FROM TeamMember;
SELECT * FROM Session_Attendance;
SELECT * FROM Workshop_Attendance;
SELECT * FROM Mentor_Attendance;
SELECT * FROM Prize;

-- Queries
-- a To show the judge is which session speaker
SELECT j.judge_name, s.title AS session_title
FROM Judge j
LEFT JOIN Sessions s ON j.judge_name = s.speaker_name;

-- b To show the judge has evaluate how many project and the average mark given
SELECT j.judge_name AS judge_name,p.category,COUNT(e.evaluation_id) AS total_evaluations,ROUND(AVG(e.score),2) AS average_score
FROM Evaluations e
JOIN Judge j ON e.judge_id = j.judge_id
JOIN Projects p ON e.project_id = p.project_id
JOIN Team t ON p.team_id = t.team_id
GROUP BY j.judge_id, j.judge_name, p.category
ORDER BY j.judge_id, p.category;

-- c To show participant who register in june
SELECT name,email,registration_date
FROM Participant
WHERE email LIKE '%@gmail.com'AND TO_CHAR(registration_date, 'MM') = '06';

-- d To show the speaker and the session who doing the session title Dev or the speaker name is Aisha Rahim that in 2025-08-02
SELECT title,speaker_name,session_date,topic
FROM Sessions
WHERE 
    (title LIKE '%Dev%' OR speaker_name LIKE '%Aisha Rahim%')
    AND session_date = TO_DATE('2025-08-02', 'YYYY-MM-DD');

-- e To show the participant name, participant univeersity and team id that won champion 
SELECT p.name,p.university,tm.team_id
FROM Participant p
JOIN TeamMember tm ON p.participant_id = tm.participant_id
WHERE tm.team_id = (
        SELECT team_id
        FROM Projects
        WHERE project_id = (
                SELECT project_id 
                FROM Prize 
                WHERE prize_name = 'Champion'
            )
    )
ORDER BY p.name;

-- f To show which two session frequently has same participant attend
SELECT s1.title AS session_1,s2.title AS session_2,COUNT(*) AS common_participant_count
FROM Workshop_Attendance wa1
JOIN Workshop_Attendance wa2 ON wa1.participant_id = wa2.participant_id AND wa1.session_id < wa2.session_id
JOIN Sessions s1 ON wa1.session_id = s1.session_id
JOIN Sessions s2 ON wa2.session_id = s2.session_id
GROUP BY s1.title, s2.title
ORDER BY common_participant_count DESC
FETCH FIRST 1 ROWS ONLY;
-- this two session workshop that frequently has same participant attend because this two session is about the frontend develop