

DROP DATABASE IF EXISTS CommunityPortal;
CREATE DATABASE CommunityPortal;
USE CommunityPortal;

CREATE TABLE Users(
user_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
city VARCHAR(100) NOT NULL,
registration_date DATE NOT NULL
);

CREATE TABLE Events(
event_id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR(200) NOT NULL,
description TEXT,
city VARCHAR(100) NOT NULL,
start_date DATETIME NOT NULL,
end_date DATETIME NOT NULL,
status ENUM('upcoming','completed','cancelled'),
organizer_id INT,
FOREIGN KEY (organizer_id) REFERENCES Users(user_id)
);

CREATE TABLE Sessions(
session_id INT PRIMARY KEY AUTO_INCREMENT,
event_id INT,
title VARCHAR(200) NOT NULL,
speaker_name VARCHAR(100) NOT NULL,
start_time DATETIME NOT NULL,
end_time DATETIME NOT NULL,
FOREIGN KEY(event_id) REFERENCES Events(event_id)
);

CREATE TABLE Registrations(
registration_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT,
event_id INT,
registration_date DATE NOT NULL,
FOREIGN KEY(user_id) REFERENCES Users(user_id),
FOREIGN KEY(event_id) REFERENCES Events(event_id)
);

CREATE TABLE Feedback(
feedback_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT,
event_id INT,
rating INT CHECK(rating BETWEEN 1 AND 5),
comments TEXT,
feedback_date DATE NOT NULL,
FOREIGN KEY(user_id) REFERENCES Users(user_id),
FOREIGN KEY(event_id) REFERENCES Events(event_id)
);

CREATE TABLE Resources(
resource_id INT PRIMARY KEY AUTO_INCREMENT,
event_id INT,
resource_type ENUM('pdf','image','link'),
resource_url VARCHAR(255) NOT NULL,
uploaded_at DATETIME NOT NULL,
FOREIGN KEY(event_id) REFERENCES Events(event_id)
);

INSERT INTO Users VALUES
(1,'Rahul Sharma','rahul@gmail.com','Hyderabad','2024-12-01'),
(2,'Priya Reddy','priya@gmail.com','Bangalore','2024-12-05'),
(3,'Arjun Kumar','arjun@gmail.com','Chennai','2024-12-10'),
(4,'Sneha Patel','sneha@gmail.com','Hyderabad','2025-01-15'),
(5,'Vikram Singh','vikram@gmail.com','Bangalore','2025-02-01');

INSERT INTO Events VALUES
(1,'Kathakali Performance','Traditional cultural show','Hyderabad','2026-06-10 10:00:00','2026-06-10 16:00:00','upcoming',1),
(2,'Rangoli Competition','Creative rangoli event','Chennai','2026-05-15 09:00:00','2026-05-15 17:00:00','completed',3),
(3,'Holi Celebration','Festival event','Bangalore','2026-07-01 10:00:00','2026-07-01 18:00:00','upcoming',2),
(4,'Community Carnival','Games and food stalls','Hyderabad','2026-08-15 09:00:00','2026-08-15 20:00:00','upcoming',4),
(5,'Skill Development Workshop','Career skills','Bangalore','2026-09-05 10:00:00','2026-09-05 16:00:00','upcoming',2),
(6,'Yoga Camp','Wellness session','Chennai','2026-10-01 06:00:00','2026-10-01 09:00:00','upcoming',3);

INSERT INTO Sessions VALUES
(1,1,'Kathakali Introduction','Dr. Srinivas Rao','2026-06-10 10:00:00','2026-06-10 11:00:00'),
(2,1,'History of Kathakali','Rahul Sharma','2026-06-10 11:15:00','2026-06-10 12:30:00'),
(3,2,'Rangoli Techniques','Anjali Patel','2026-05-15 09:30:00','2026-05-15 11:00:00'),
(4,3,'Holi Safety Awareness','Priya Reddy','2026-07-01 10:00:00','2026-07-01 11:30:00'),
(5,4,'Carnival Opening Ceremony','Vikram Singh','2026-08-15 09:00:00','2026-08-15 10:00:00'),
(6,5,'Communication Skills','Rahul Sharma','2026-09-05 10:00:00','2026-09-05 12:00:00');

INSERT INTO Registrations VALUES
(1,1,1,'2026-05-01'),
(2,2,1,'2026-05-02'),
(3,3,2,'2026-04-30'),
(4,4,4,'2026-07-20'),
(5,5,5,'2026-08-20'),
(6,1,1,'2026-05-03');

INSERT INTO Feedback VALUES
(1,3,2,4,'Beautiful event','2026-05-16'),
(2,4,2,5,'Very creative','2026-05-16'),
(3,2,1,2,'Needs better seating','2026-06-11');

INSERT INTO Resources VALUES
(1,1,'pdf','kathakali.pdf','2026-05-01 10:00:00'),
(2,2,'image','rangoli.jpg','2026-04-20 09:00:00'),
(3,3,'link','holi_link','2026-06-25 15:00:00'),
(4,4,'pdf','carnival.pdf','2026-07-25 12:00:00'),
(5,5,'pdf','skill.pdf','2026-08-25 11:00:00');

--1. List all upcoming events in the user's city along with the organizer's name.
SELECT u.full_name,e.title,e.city,e.start_date FROM Users u JOIN Registrations r ON u.user_id=r.user_id JOIN Events e ON r.event_id=e.event_id WHERE e.status='upcoming' AND u.city=e.city ORDER BY e.start_date;

--2. Calculate the average rating for each event and list them in descending order.
SELECT e.title,AVG(f.rating) avg_rating,COUNT(*) total_feedback FROM Events e JOIN Feedback f ON e.event_id=f.event_id GROUP BY e.event_id HAVING COUNT(*)>=1 ORDER BY avg_rating DESC;

--3. Find users who have not registered for any events in the last 3 months.
SELECT * FROM Users WHERE user_id NOT IN (SELECT user_id FROM Registrations WHERE registration_date>=DATE('2026-09-01')-INTERVAL 90 DAY);

--4. List all sessions that are scheduled between 10 AM and 12 PM.
SELECT event_id,COUNT(*) session_count FROM Sessions WHERE HOUR(start_time) BETWEEN 10 AND 11 GROUP BY event_id;

--5. List the top 5 cities with the most event registrations.
SELECT u.city,COUNT(DISTINCT r.registration_id) registrations FROM Users u JOIN Registrations r ON u.user_id=r.user_id GROUP BY u.city ORDER BY registrations DESC LIMIT 5;

--6. List the number of PDFs, images, and links available for each event.
SELECT e.title,SUM(resource_type='pdf') pdfs,SUM(resource_type='image') images,SUM(resource_type='link') links_count FROM Events e LEFT JOIN Resources r ON e.event_id=r.event_id GROUP BY e.event_id;

--7. List all feedback with ratings less than 3 along with the user's name and event title.
SELECT u.full_name,e.title,f.rating,f.comments FROM Feedback f JOIN Users u ON f.user_id=u.user_id JOIN Events e ON f.event_id=e.event_id WHERE f.rating<3;

--8. List all upcoming events along with the number of sessions they have.
SELECT e.title,COUNT(s.session_id) sessions FROM Events e LEFT JOIN Sessions s ON e.event_id=s.event_id WHERE e.status='upcoming' GROUP BY e.event_id;

--9. List the total number of events organized by each user along with the event status.
SELECT u.full_name,e.status,COUNT(*) total_events FROM Events e JOIN Users u ON e.organizer_id=u.user_id GROUP BY u.user_id,e.status;

--10. List all events that have no feedback yet.
SELECT e.title FROM Events e JOIN Registrations r ON e.event_id=r.event_id LEFT JOIN Feedback f ON e.event_id=f.event_id WHERE f.feedback_id IS NULL GROUP BY e.event_id;

--11. List the number of users registered each month.
SELECT registration_date,COUNT(*) FROM Users GROUP BY registration_date;

--12. Find the event with the longest average session duration.
SELECT e.title,COUNT(s.session_id) total_sessions FROM Events e JOIN Sessions s ON e.event_id=s.event_id GROUP BY e.event_id ORDER BY total_sessions DESC LIMIT 1;

--13. Calculate the average rating for events in each city.
SELECT e.city,AVG(f.rating) avg_rating FROM Events e JOIN Feedback f ON e.event_id=f.event_id GROUP BY e.city;

--14. List the top 3 events with the highest number of registrations.
SELECT e.title,COUNT(r.registration_id) regs FROM Events e JOIN Registrations r ON e.event_id=r.event_id GROUP BY e.event_id ORDER BY regs DESC LIMIT 3;

--15. List all sessions that have overlapping time slots.
SELECT s1.event_id,s1.title,s2.title FROM Sessions s1 JOIN Sessions s2 ON s1.event_id=s2.event_id AND s1.session_id<s2.session_id AND s1.start_time<s2.end_time AND s2.start_time<s1.end_time;

--16. Find users who registered for events but never attended any sessions.
SELECT * FROM Users u WHERE registration_date>='2026-08-01' AND NOT EXISTS(SELECT 1 FROM Registrations r WHERE r.user_id=u.user_id);

--17. List speakers who are conducting more than one session.
SELECT speaker_name,COUNT(*) FROM Sessions GROUP BY speaker_name HAVING COUNT(*)>1;

--18. List all events that do not have any resources uploaded.
SELECT e.title FROM Events e LEFT JOIN Resources r ON e.event_id=r.event_id WHERE r.resource_id IS NULL;

--19. For each completed event, list the total number of registrations and the average rating.
SELECT e.title,COUNT(DISTINCT r.registration_id),AVG(f.rating) FROM Events e LEFT JOIN Registrations r ON e.event_id=r.event_id LEFT JOIN Feedback f ON e.event_id=f.event_id WHERE e.status='completed' GROUP BY e.event_id;

--20. List users along with the number of events they have registered for and the number of feedbacks they have given.
SELECT u.full_name,COUNT(DISTINCT r.event_id),COUNT(DISTINCT f.feedback_id) FROM Users u LEFT JOIN Registrations r ON u.user_id=r.user_id LEFT JOIN Feedback f ON u.user_id=f.user_id GROUP BY u.user_id;

--21. List the top 5 users who have given the most feedback.
SELECT u.full_name,COUNT(f.feedback_id) total_feedback FROM Users u JOIN Feedback f ON u.user_id=f.user_id GROUP BY u.user_id ORDER BY total_feedback DESC LIMIT 5;

--22. Find users who have registered for the same event multiple times.
SELECT user_id,event_id,COUNT(*) FROM Registrations GROUP BY user_id,event_id HAVING COUNT(*)>1;

--23. List the number of registrations for each month.
SELECT DATE_FORMAT(registration_date,'%Y-%m') month,COUNT(*) FROM Registrations GROUP BY month;

--24. Calculate the average session duration for each event.
SELECT e.title,AVG(TIMESTAMPDIFF(MINUTE,s.start_time,s.end_time)) avg_duration FROM Events e JOIN Sessions s ON e.event_id=s.event_id GROUP BY e.event_id;

--25. List all events that do not have any sessions scheduled.
SELECT e.title FROM Events e LEFT JOIN Sessions s ON e.event_id=s.event_id WHERE s.session_id IS NULL;
