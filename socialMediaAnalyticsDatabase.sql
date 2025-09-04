-- 1. Database and Tables

-- Create Database
CREATE DATABASE SocialMediaDB;
USE SocialMediaDB;

-- Users Table
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Posts Table
CREATE TABLE Posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    content VARCHAR(500),
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) 
);

-- Comments Table
CREATE TABLE Comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT,
    user_id INT,
    comment_text VARCHAR(300),
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Likes Table
CREATE TABLE Likes (
    like_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    post_id INT,
    comment_id INT NULL,
    like_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (comment_id) REFERENCES Comments(comment_id)
);

-- Followers Table
CREATE TABLE Followers (
    follower_id INT,
    followed_user_id INT,
    follow_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(follower_id, followed_user_id),
    FOREIGN KEY (follower_id) REFERENCES Users(user_id),
    FOREIGN KEY (followed_user_id) REFERENCES Users(user_id)
);


-- 2. Data

-- Users
INSERT INTO Users (name, email, phone, city) VALUES
('Rahul Sharma','rahul.sharma@example.com','9876543210','Bangalore'),
('Priya Reddy','priya.reddy@example.com','9123456780','Hyderabad'),
('Amit Verma','amit.verma@example.com','9812345678','Delhi'),
('Neha Kapoor','neha.kapoor@example.com','9900123456','Mumbai'),
('Ravi Kumar','ravi.kumar@example.com','9876501234','Kolkata'),
('Sanya Mehta','sanya.mehta@example.com','9123009876','Chennai'),
('Vikram Singh','vikram.singh@example.com','9988776655','Pune'),
('Anjali Sharma','anjali.sharma@example.com','9876512345','Bangalore'),
('Manish Gupta','manish.gupta@example.com','9123456789','Delhi'),
('Pooja Joshi','pooja.joshi@example.com','9876509876','Mumbai'),
('Rohan Iyer','rohan.iyer@example.com','9811223344','Chennai'),
('Sneha Jain','sneha.jain@example.com','9877712345','Hyderabad'),
('Karan Patel','karan.patel@example.com','9988001122','Ahmedabad'),
('Divya Nair','divya.nair@example.com','9876541122','Kerala'),
('Aditya Rao','aditya.rao@example.com','9123450011','Bangalore'),
('Tanya Singh','tanya.singh@example.com','9876540099','Delhi'),
('Harsh Verma','harsh.verma@example.com','9812340099','Mumbai'),
('Isha Mehta','isha.mehta@example.com','9988770011','Pune'),
('Vineet Kapoor','vineet.kapoor@example.com','9876500012','Bangalore'),
('Megha Sharma','megha.sharma@example.com','9123450012','Hyderabad');

-- Posts (20 posts, some users have multiple)
INSERT INTO Posts (user_id, content) VALUES
(1,'Exploring Bangalore!'),(2,'My first blog post'),
(3,'Learning SQL is fun!'),(4,'Travel to Goa planned'),
(5,'Good morning everyone'),(6,'Healthy living tips'),
(7,'Weekend vibes'),(8,'My new car!'),
(9,'Just completed a marathon'),(10,'Movie night tonight'),
(11,'Coffee time!'),(12,'Coding challenge solved'),
(13,'Excited for the weekend'),(14,'New recipe tried today'),
(15,'Attending tech conference'),(16,'Beautiful sunset today'),
(17,'Reading a new book'),(18,'Workout session done'),
(19,'Started meditation'),(20,'Planning a trip');

-- Comments (20 comments)
INSERT INTO Comments (post_id, user_id, comment_text) VALUES
(1,2,'Looks amazing!'),(1,3,'Have fun!'),
(2,1,'Great start!'),(2,4,'Keep posting!'),
(3,5,'SQL is useful'),(3,6,'Nice work'),
(4,7,'Enjoy your trip'),(4,8,'Take lots of photos'),
(5,9,'Good morning!'),(5,10,'Have a nice day'),
(6,11,'Very helpful tips'),(6,12,'Thanks for sharing'),
(7,13,'Weekend mode!'),(7,14,'Enjoy!'),
(8,15,'Congrats!'),(8,16,'Awesome!'),
(9,17,'Well done!'),(9,18,'Inspiring'),
(10,19,'Sounds fun!'),(10,20,'Enjoy the movie!');

-- Likes (20 likes)
INSERT INTO Likes (user_id, post_id) VALUES
(1,2),(2,1),(3,4),(4,3),(5,6),(6,5),
(7,8),(8,7),(9,10),(10,9),(11,12),(12,11),
(13,14),(14,13),(15,16),(16,15),(17,18),(18,17),(19,20),(20,19);

-- Followers (20 relationships)
INSERT INTO Followers (follower_id, followed_user_id) VALUES
(1,2),(2,1),(3,4),(4,3),(5,6),(6,5),
(7,8),(8,7),(9,10),(10,9),(11,12),(12,11),
(13,14),(14,13),(15,16),(16,15),(17,18),(18,17),(19,20),(20,19);




-- 3. Queries

-- 3.1 Read all posts with user info

SELECT p.post_id, p.content, u.name AS user_name
FROM Posts p
JOIN Users u ON p.user_id = u.user_id;


-- 3.2 Total posts per user

SELECT u.name, COUNT(p.post_id) AS total_posts
FROM Users u
LEFT JOIN Posts p ON u.user_id = p.user_id
GROUP BY u.name;


-- 3.2 Total comments per post

SELECT p.post_id, p.content, COUNT(c.comment_id) AS total_comments
FROM Posts p
LEFT JOIN Comments c ON p.post_id = c.post_id
GROUP BY p.post_id, p.content;


-- 3.3 Total likes per post

SELECT p.post_id, p.content, COUNT(l.user_id) AS total_likes
FROM Posts p
LEFT JOIN Likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content;


-- 3.4 Users with most followers

SELECT u.name, COUNT(f.follower_id) AS total_followers
FROM Users u
LEFT JOIN Followers f ON u.user_id = f.followed_user_id
GROUP BY u.name
ORDER BY total_followers DESC;


curd operations 
1.create new post
2.delete a like
4.update a like