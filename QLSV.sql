CREATE TABLE Class (
    ClassID VARCHAR(10) PRIMARY KEY,      
    ClassName NVARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    StudentID VARCHAR(10) PRIMARY KEY,     
    StudentName NVARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    Address NVARCHAR(255),
    ClassID VARCHAR(10),                 
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

CREATE TABLE Users (
    Username NVARCHAR(50) PRIMARY KEY,
    Password NVARCHAR(50) NOT NULL
);



INSERT INTO Class (ClassID, ClassName) VALUES
('C001', N'Lớp Toán'),
('C002', N'Lớp Văn'),
('C003', N'Lớp Tiếng Anh'),
('C004', N'Lớp Tin học'),
('C005', N'Lớp Hóa');

INSERT INTO Students (StudentID, StudentName, Phone, Address, ClassID) VALUES
('S001', N'Nguyễn Văn An', '0901111111', N'Hà Nội', 'C001'),
('S002', N'Trần Thị Lan', '0902222222', N'Hà Nội', 'C001'),
('S003', N'Lê Minh Hoàng', '0903333333', N'Hải Phòng', 'C002'),
('S004', N'Phạm Thị Hương', '0904444444', N'Hải Dương', 'C002'),
('S005', N'Hoàng Đức Long', '0905555555', N'Hà Nội', 'C003'),
('S006', N'Nguyễn Thị Mai', '0906666666', N'Thái Bình', 'C003'),
('S007', N'Đỗ Văn Nam', '0907777777', N'Nam Định', 'C004'),
('S008', N'Vũ Thị Thu', '0908888888', N'Ninh Bình', 'C004'),
('S009', N'Bùi Quang Huy', '0909999999', N'Hà Nội', 'C005'),
('S010', N'Phan Thị Ngọc', '0910000000', N'TP Hồ Chí Minh', 'C005');



INSERT INTO Users (Username, Password)
VALUES ('admin', '123456');

