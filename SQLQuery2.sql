--CREATE DATABASE HogwartsGV;
--GO

--USE HogwartsGV;
--GO

-- Факультети
--CREATE TABLE Faculties
--(
--    Id INT IDENTITY PRIMARY KEY,
--    Name NVARCHAR(100) NOT NULL,
--    Financing MONEY NOT NULL
--);

--CREATE TABLE Departments
--(
--    Id INT IDENTITY PRIMARY KEY,
--    Name NVARCHAR(100) NOT NULL,
--    Financing MONEY NOT NULL,
--    FacultyId INT NOT NULL,
--    FOREIGN KEY (FacultyId) REFERENCES Faculties(Id)
--);

--CREATE TABLE Teachers
--(
--    Id INT IDENTITY PRIMARY KEY,
--    Name NVARCHAR(50) NOT NULL,
--    Surname NVARCHAR(50) NOT NULL,
--    Salary MONEY NOT NULL,
--    DepartmentId INT NOT NULL,
--    FOREIGN KEY (DepartmentId) REFERENCES Departments(Id)
--);

--CREATE TABLE Groups
--(
--    Id INT IDENTITY PRIMARY KEY,
--    Name NVARCHAR(50) NOT NULL
--);

--CREATE TABLE Students
--(
--    Id INT IDENTITY PRIMARY KEY,
--    Name NVARCHAR(50) NOT NULL,
--    Surname NVARCHAR(50) NOT NULL
--);

--CREATE TABLE Subjects
--(
--    Id INT IDENTITY PRIMARY KEY,
--    Name NVARCHAR(100) NOT NULL
--);

--CREATE TABLE LectureRooms
--(
--    Id INT IDENTITY PRIMARY KEY,
--    RoomNumber NVARCHAR(20) NOT NULL
--);

--CREATE TABLE Lectures
--(
--    Id INT IDENTITY PRIMARY KEY,
--    SubjectId INT NOT NULL,
--    TeacherId INT NOT NULL,
--    RoomId INT NOT NULL,
--    DayOfWeek NVARCHAR(20) NOT NULL,

--    FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
--    FOREIGN KEY (TeacherId) REFERENCES Teachers(Id),
--    FOREIGN KEY (RoomId) REFERENCES LectureRooms(Id)
--);

--CREATE TABLE GroupLectures
--(
--    GroupId INT NOT NULL,
--    LectureId INT NOT NULL,

--    PRIMARY KEY(GroupId, LectureId),

--    FOREIGN KEY(GroupId) REFERENCES Groups(Id),
--    FOREIGN KEY(LectureId) REFERENCES Lectures(Id)
--);

--CREATE TABLE GroupStudents
--(
--    GroupId INT NOT NULL,
--    StudentId INT NOT NULL,

--    PRIMARY KEY(GroupId, StudentId),

--    FOREIGN KEY(GroupId) REFERENCES Groups(Id),
--    FOREIGN KEY(StudentId) REFERENCES Students(Id)
--);

									--   ЗАПОВНЕННЯ

--INSERT INTO Faculties (Name, Financing)
--VALUES
--('Computer Science', 1000000),
--('Magic Engineering', 800000);

--INSERT INTO Departments (Name, Financing, FacultyId)
--VALUES
--('Software Development', 500000, 1),
--('Cyber Security', 350000, 1),
--('Magic Systems', 400000, 2);

--INSERT INTO Teachers (Name, Surname, Salary, DepartmentId)
--VALUES
--('Dave', 'McQueen', 42000, 1),
--('Jack', 'Underhill', 45000, 1),
--('Severus', 'Snape', 50000, 3),
--('Minerva', 'McGonagall', 48000, 3);

--INSERT INTO Groups (Name)
--VALUES
--('P107'),
--('P108'),
--('P109');

--INSERT INTO Students (Name, Surname)
--VALUES
--('Harry', 'Potter'),
--('Hermione', 'Granger'),
--('Ron', 'Weasley'),
--('Draco', 'Malfoy'),
--('Luna', 'Lovegood'),
--('Neville', 'Longbottom');

--INSERT INTO Subjects (Name)
--VALUES
--('SQL'),
--('Databases'),
--('Programming'),
--('Defence Against Dark Arts');

--INSERT INTO LectureRooms (RoomNumber)
--VALUES
--('D201'),
--('A101'),
--('B305');

--INSERT INTO Lectures
--(SubjectId, TeacherId, RoomId, DayOfWeek)
--VALUES
--(1,1,1,'Monday'),
--(2,1,2,'Tuesday'),
--(3,2,1,'Wednesday'),
--(4,3,3,'Thursday'),
--(1,2,1,'Friday'),
--(2,4,2,'Monday');

--INSERT INTO GroupLectures
--VALUES
--(1,1),
--(1,2),
--(2,3),
--(2,4),
--(3,5),
--(3,6);

--INSERT INTO GroupStudents
--VALUES
--(1,1),
--(1,2),
--(2,3),
--(2,4),
--(3,5),
--(3,6);

						-- 11 ЗАПИТІВ

--SELECT COUNT(*) AS TeachersCount
--FROM Teachers t
--JOIN Departments d ON t.DepartmentId = d.Id
--WHERE d.Name = 'Software Development';

--SELECT COUNT(*) AS LecturesCount
--FROM Lectures l
--JOIN Teachers t ON l.TeacherId = t.Id
--WHERE t.Name = 'Dave'
--  AND t.Surname = 'McQueen';

--SELECT COUNT(*) AS ClassesCount
--FROM Lectures l
--JOIN LectureRooms r ON l.RoomId = r.Id
--WHERE r.RoomNumber = 'D201';

--SELECT
--    r.RoomNumber,
--    COUNT(*) AS LecturesCount
--FROM Lectures l
--JOIN LectureRooms r ON l.RoomId = r.Id
--GROUP BY r.RoomNumber;

--SELECT COUNT(DISTINCT gs.StudentId) AS StudentsCount
--FROM Lectures l
--JOIN Teachers t ON l.TeacherId = t.Id
--JOIN GroupLectures gl ON l.Id = gl.LectureId
--JOIN GroupStudents gs ON gl.GroupId = gs.GroupId
--WHERE t.Name = 'Jack'
--  AND t.Surname = 'Underhill';

--SELECT AVG(t.Salary) AS AverageSalary
--FROM Teachers t
--JOIN Departments d ON t.DepartmentId = d.Id
--JOIN Faculties f ON d.FacultyId = f.Id
--WHERE f.Name = 'Computer Science';

--SELECT
--    MIN(StudentCount) AS MinStudents,
--    MAX(StudentCount) AS MaxStudents
--FROM
--(
--    SELECT COUNT(*) AS StudentCount
--    FROM GroupStudents
--    GROUP BY GroupId
--) AS Counts;

--SELECT AVG(Financing) AS AverageFinancing
--FROM Departments;

--SELECT
--    t.Name + ' ' + t.Surname AS Teacher,
--    COUNT(DISTINCT l.SubjectId) AS SubjectsCount
--FROM Teachers t
--LEFT JOIN Lectures l ON t.Id = l.TeacherId
--GROUP BY t.Name, t.Surname;

--SELECT
--    DayOfWeek,
--    COUNT(*) AS LecturesCount
--FROM Lectures
--GROUP BY DayOfWeek;

--SELECT
--    r.RoomNumber,
--    COUNT(DISTINCT d.Id) AS DepartmentsCount
--FROM Lectures l
--JOIN LectureRooms r ON l.RoomId = r.Id
--JOIN Teachers t ON l.TeacherId = t.Id
--JOIN Departments d ON t.DepartmentId = d.Id
--GROUP BY r.RoomNumber;