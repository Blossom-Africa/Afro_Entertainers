-- Create database
CREATE DATABASE africa_entertainers;
USE africa_entertainers;

-- creating BasicInfo table --
CREATE TABLE basic_info (personal_id INT PRIMARY KEY, name VARCHAR(100), country VARCHAR(50), age INT, gender CHAR(1), occupation VARCHAR(100), marital_status TEXT);

-- creating CareerDetails table --
CREATE TABLE career_details (personal_id INT, occupation VARCHAR(100), active_years VARCHAR(20), genres VARCHAR(200), notable_work VARCHAR(200), FOREIGN KEY (personal_id) REFERENCES basic_info(personal_id));

-- creating achievements table --
CREATE TABLE achievements (personal_id INT, awards VARCHAR(200), net_worth_million DECIMAL (10, 2), social_media_followers DECIMAL (10, 3), name VARCHAR(100), FOREIGN KEY (personal_id) REFERENCES basic_info(personal_id));

-- creating contributions table --
CREATE TABLE contributions (personal_id INT, name VARCHAR(100), other_works VARCHAR(200), philanthropy VARCHAR(200), political_involvement VARCHAR(200),FOREIGN KEY (personal_id) REFERENCES basic_info(personal_id));

-- creating Residency table --
CREATE TABLE residency (personal_id INT, country VARCHAR(50), region VARCHAR(50), residence VARCHAR(200), name VARCHAR(100), FOREIGN KEY (personal_id) REFERENCES basic_info( personal_id));

-- Insert 20 entertainers: BasicInfo
INSERT INTO basic_info VALUES
(1,'Burna Boy','Nigeria',32,'M','Musician', 'single'),
(2,'Wizkid','Nigeria', 30,'M','Musician', 'single'),
(3,'Tems','Nigeria',27,'F','Musician', 'single'),
(4,'Lupita Amondi Nyongo','Kenya',42,'F','Actress', 'single'),
(5,'Tiwa Savage','Nigeria',41,'F','Musician/Actress', 'divorced'),
(6,'Shatta Wale','Ghana',38,'M','Musician/Actor', 'single'),
(7,'Omah Lay','Nigeria',26,'M','Musician', 'single'),
(8,'Ayra Starr','Nigeria',21,'F','Musician', 'single'),
(9,'John Dumelo','Ghana',41,'M','Actor', 'married'),
(10,'Khaby Lame','Senegal/Italy',25,'M','Social Creator', 'divorced'),
(11,'Davido','Nigeria',31,'M','Musician', 'married'),
(12,'Diamond Platnumz','Tanzania',33,'M','Musician', 'married'),
(13,'Master KG','South Africa',29,'M','Musician', 'single' ),
(14,'Tyla','South Africa',21,'F','Musician', 'single'),
(15,'Angélique Kidjo','Benin','64','F','Musician/Actress', 'married'),
(16,'Sona Jobarteh','Gambia',41,'F','Musician', 'single'),
(17,'John Kani','South Africa',82,'M','Actor','married'),
(18,'Menna Shalabi','Egypt',42,'F','Actor', 'single'),
(19,'Pascal Tokodi','Kenya',32,'M','Musician/Actor', 'married'),
(20,'Fireboy DML','Nigeria',25,'M','Musician', 'single');

-- CareerDetails
INSERT INTO career_details VALUES
(1,'Musician','2010–present','Afrobeats, Reggae','Sitting On Top Of The World'),
(2,'Musician','2010–present','Afrobeats','Multiple chart‑toppers'),
(3,'Musician','2018–present','R&B, Afropop','Album-Born in the Wild'),
(4,'Actor','2005–present','Drama,','12 Years a Slave'),
(5,'Musician/Actress','2009–present','Afrobeats, R&B','Film *Water & Garri*'),
(6,'Musician/Actor','2010–present','Dancehall, Reggae','Dancehall King'),
(7,'Musician','2018–present','Afrobeats','EP-Get Layd'),
(8,'Musician','2021–present','Afropop','MOBO-winning features'),
(9,'Actor','1991–present','Romantic Drama','The King is Mine'),
(10,'Social Media Creator','2020–present','Comedy, Satire','TikTok’s most-followed'),
(11,'Musician','2011–present','Afrobeats','Fall, If'),
(12,'Musician','2006–present','Bongo Flava','Yope, international collabs'),
(13,'Musician','2016–present','Amapiano, House','Jerusalema'),
(14,'Musician','2021–present','Amapiano, Pop','Water Grammy winner'),
(15,'Musician/Actress','1982–present','World, Afropop','5× Grammy awards'),
(16,'Musician','2007–present','Kora fusion, World','Film scores, international tours'),
(17,'Actor','1965–present','Drama','Black Panther'),
(18,'Actor','2001–present','Drama','Weekend Getaway & 100+ films'),
(19,'Musician/Actor','2010–present','Afropop, Afrofusion','AMVCA Best Supporting Actor'),
(20,'Musician','2019–present','Afrobeats, R&B','Jealous-Peru');

-- inserting values in to Achievements table
INSERT INTO Achievements VALUES
(1,'Multiple Grammy nominations','35','18.0','Burna Boy'),
(2,'166 awards; Grammy nominee','32','18.2','Wizkid'),
(3,'Billboard Women Award; Grammy wins','5','6.6','Tems'),
(4,'Oscar, Best Supporting Actress','10','11.3','Lupita Amondi Nyongo'),
(5,'MTV EMA Best African Act','10','19.2','Tiwa Savage'),
(6,'VGMA Artiste of the Year','6','4.6','Shatta Wale'),
(7,'Rising star awards','3.2','4.8','Omah Lay'),
(8,'MOBO Awards','1.5','6.4','Ayra Starr'),
(9,'Best Actor, Ghana Movie Awards','1.2','3.6','John Dumelo'),
(10,'TikTok star','18','80.2','Khaby Lame'),
(11,'Multiple awards; Grammy wins','40','30.0','Davido'),
(12,'MTV EMA nominee','7','18.6','Diamond Platnumz'),
(13,'MTV GOTY & global charts','3','2.0','Master KG'),
(14,'Grammy Best African Music Performance','2','11.6','Tyla'),
(15,'5× Grammy Awards','15','0.75','Angélique Kidjo'),
(16,'First female pro kora player','1','0.857','Sona Jobarteh'),
(17,'Tony Award','6','0.06','Bonsile John Kani'),
(18,'Dubai International Film Festival, Best Actress','0.29','3.5','Menna Shalaby'),
(19,'AMVCA Best Supporting Actor','0.5','1.2','Pascal Tokodi'),
(20,'Headlining tours','3','4.9','Fireboy DML');

-- inserting values in to Contributions table --
INSERT INTO contributions VALUES
(1,'Burna Boy','UEFA ambassador; Pepsi','Youth education in Nigeria','Climate advocacy'),
(2,'Wizkid','Endorsed Nike, Pepsi','Charity concerts','Unity advocacy'),
(3,'Tems','San Diego FC co-owner','Women empowerment',''),
(4,'Lupita Amondi Nyongo','Author, Sulwe',' UN Women’s HeForShe Campaign','Immigrant & Refugee Rights'),
(5,'Tiwa Savage','Co-produced *Water & Garri*','Domestic abuse support','UK debate mentions'),
(6,'Shatta Wale','Films *Taking Over*, *Never Say Never*','School building','Critic of e-levy'),
(7,'Omah Lay','Global tours','Mental health advocacy',' '),
(8,'Ayra Starr','Festival headliner','Music education outreach', ' '),
(9,'John Dumelo','Farmer','Supporting a Visually Impaired Law Student','Deputy Agric Minister'),
(10,'Khaby Lame','Film judge, UNICEF','Global charity', ' '),
(11,'Davido','Endorsements; Davido Music Worldwide','Scholarship funds','Youth development'),
(12,'Diamond Platnumz','Film cameos; record label','HIV awareness campaigns', ' '),
(13,'Master KG','UNICEF campaigns for children','Children’s education drives', ' '),
(14,'Tyla','MTV/Vogue crossover; fashion','Women empowerment',''),
(15,'Angélique Kidjo','Actor, author, global stages','Education activist; UNICEF', ' '),
(16,'Sona Jobarteh','Film composer','Cultural preservation', ' '),
(17,'John Kani','Theatre','John Kani Theatre Foundation','Anti-Apartheid Activist'),
(18,'Menna Shalabi','Jury & Festival Roles','Disability Advocacy','Gender Equality Advocate'),
(19,'Pascal Tokodi','TV, music','Children’s charity', ' '),
(20,'Fireboy DML','Fashion collabs','Mental health charity', ' ');

--  inserting values in to Residency table
INSERT INTO residency VALUES
(1,'Nigeria','Lagos','Lagos, Nigeria','Burna Boy'),
(2,'Nigeria','Lagos','London & Lagos','Wizkid'),
(3,'Nigeria','Lagos','Lagos, Nigeria','Tems'),
(4,'Kenya','Nairobi','New York, USA','Lupita Amondi Nyongo'),
(5,'Nigeria/UK','Lagos/London','London, UK','Tiwa Savage'),
(6,'Ghana','Accra','Accra, Ghana','Shatta Wale'),
(7,'Nigeria','Lagos','Lagos, Nigeria','Omah Lay'),
(8,'Nigeria','Lagos','Lagos, Nigeria','Ayra Starr'),
(9,'Ghana','East Legon, Accra','Ghana','John Dumelo'),
(10,'Senegal/Italy','Turin region','Turin, Italy','Khaby Lame'),
(11,'Nigeria','Lagos','Lagos, Nigeria','Davido'),
(12,'Tanzania','Dar es Salaam','Dar es Salaam, Tanzania','Diamond Platnumz'),
(13,'South Africa','Johannesburg','Johannesburg, South Africa','Master KG'),
(14,'South Africa','Cape Town','Cape Town, South Africa','Tyla'),
(15,'Benin/France','Ouidah/Paris','Paris, France','Angélique Kidjo'),
(16,'Gambia','Banjul','Banjul, Gambia','Sona Jobarteh'),
(17,'South Africa','Cape Town','South Africa','John Kani'),
(18,'Egypt','Giza','Greater Cairo, Egypt','Menna Shalabi'),
(19,'Kenya','Nairobi','Nairobi, Kenya','Pascal Tokodi'),
(20,'Nigeria','Lagos','Lagos, Nigeria','Fireboy DML');

-- Selecting all tables
SELECT *
FROM basic_info;

SELECT *
FROM achievements;

SELECT *
FROM career_details;

SELECT *
FROM contributions;

SELECT *
FROM residency;

-- Q1. Who are the top 5 richest entertainers?
SELECT b.name, a.net_worth_million
FROM basic_info b
JOIN achievements a ON b.personal_id = a.personal_id
ORDER BY a.net_worth_million DESC
LIMIT 5;

 -- Q2. How many entertainers are from each country?
SELECT country, COUNT(*) AS total_entertainers
FROM basic_info
GROUP BY country
ORDER BY total_entertainers DESC;

-- Q3. Who are the Top 5 Most Famous Entertainers by Followers
SELECT b.name, a.social_media_followers
FROM basic_info b
JOIN achievements a ON b.personal_id = a.personal_id
ORDER BY a.social_media_followers DESC
LIMIT 5;

-- Q4. Which female entertainers have a grammy award and are below 40 years?
SELECT b.name, b.age, a.awards
FROM basic_info b
JOIN achievements a ON b.personal_id = a.personal_id
WHERE b.gender = 'F'
  AND b.age < 40
  AND a.awards LIKE '%Grammy%';
    
-- Q5. Which Entertainers Double As Musician and Actor
SELECT b.name, c.occupation
FROM basic_info b
JOIN career_details c ON b.personal_id = c.personal_id
WHERE c.occupation LIKE '%Musician%' AND c.occupation LIKE '%Actor%';
    
-- Q6. List all entertainers whose genre includes ‘Afrobeats’.
SELECT b.name, c.genres
FROM basic_info b
JOIN career_details c ON b.personal_id = c.personal_id
WHERE c.genres LIKE '%Afrobeats%';

-- Q7. Who are the 5 least wealthy entertainers
SELECT a.name, b.gender, a.net_worth_million, b.country
FROM achievements a
JOIN basic_info b ON a.personal_id = b.personal_id
ORDER BY a.net_worth_million ASC
LIMIT 5;

-- Q8. List all entertainers who have received an Oscar, along with their gender and net worth.
SELECT a.name, b.gender, a.awards, a.net_worth_million
FROM achievements a
JOIN basic_info b ON a.personal_id = b.personal_id
WHERE a.awards LIKE '%Oscar%'
ORDER BY b.gender;




