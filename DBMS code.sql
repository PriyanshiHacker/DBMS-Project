CREATE DATABASE IF NOT EXISTS FitnessDB;
USE FitnessDB;
CREATE TABLE Member (
    Member_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Date_of_Birth DATE,
    Gender VARCHAR(20),
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    Street VARCHAR(100),
    City VARCHAR(60),
    State VARCHAR(60),
    Postal_Code VARCHAR(15),
    Registration_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB;
CREATE TABLE Trainer (
    Trainer_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    Specialization VARCHAR(100),
    Hire_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB;

CREATE TABLE Membership_Plan (
    Plan_ID INT AUTO_INCREMENT PRIMARY KEY,
    Plan_Name VARCHAR(80) NOT NULL UNIQUE,
    Duration_Months INT NOT NULL CHECK (Duration_Months > 0),
    Fee DECIMAL(10,2) NOT NULL CHECK (Fee > 0),
    Description TEXT,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB;

CREATE TABLE Membership (
    Membership_ID INT AUTO_INCREMENT PRIMARY KEY,
    Member_ID INT NOT NULL,
    Plan_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CONSTRAINT fk_membership_member
        FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    CONSTRAINT fk_membership_plan
        FOREIGN KEY (Plan_ID) REFERENCES Membership_Plan(Plan_ID),
    CHECK (End_Date >= Start_Date)
) ENGINE=InnoDB;

CREATE TABLE Exercise (
    Exercise_ID INT AUTO_INCREMENT PRIMARY KEY,
    Exercise_Name VARCHAR(100) NOT NULL,
    Muscle_Group VARCHAR(60),
    Exercise_Type VARCHAR(60),
    Difficulty_Level VARCHAR(30),
    Description TEXT
) ENGINE=InnoDB;

CREATE TABLE Workout_Plan (
    Workout_Plan_ID INT AUTO_INCREMENT PRIMARY KEY,
    Plan_Name VARCHAR(100) NOT NULL,
    Created_Date DATE NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    Notes TEXT,
    Trainer_ID INT NOT NULL,
    Member_ID INT NOT NULL,
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID),
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
) ENGINE=InnoDB;

CREATE TABLE Workout_Plan_Exercise (
    Workout_Plan_ID INT NOT NULL,
    Exercise_ID INT NOT NULL,
    Sets INT NOT NULL CHECK (Sets > 0),
    Repetitions INT NOT NULL CHECK (Repetitions > 0),
    Sequence_Order INT NOT NULL CHECK (Sequence_Order > 0),
    Rest_Duration INT CHECK (Rest_Duration IS NULL OR Rest_Duration >= 0),
    PRIMARY KEY (Workout_Plan_ID, Exercise_ID),
    FOREIGN KEY (Workout_Plan_ID)
        REFERENCES Workout_Plan(Workout_Plan_ID),
    FOREIGN KEY (Exercise_ID)
        REFERENCES Exercise(Exercise_ID)
) ENGINE=InnoDB;

CREATE TABLE Training_Session (
    Session_ID INT AUTO_INCREMENT PRIMARY KEY,
    Session_Date DATE NOT NULL,
    Start_Time TIME NOT NULL,
    Duration_Minutes INT NOT NULL CHECK (Duration_Minutes > 0),
    Session_Type VARCHAR(50) NOT NULL,
    Notes TEXT,
    Status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    Member_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
) ENGINE=InnoDB;

CREATE TABLE Attendance (
    Attendance_ID INT AUTO_INCREMENT PRIMARY KEY,
    Attendance_Date DATE NOT NULL,
    Check_In_Time TIME NOT NULL,
    Check_Out_Time TIME,
    Member_ID INT NOT NULL,
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    CHECK (Check_Out_Time IS NULL OR Check_Out_Time >= Check_In_Time)
) ENGINE=InnoDB;

CREATE TABLE Fitness_Goal (
    Goal_ID INT AUTO_INCREMENT PRIMARY KEY,
    Goal_Type VARCHAR(60) NOT NULL,
    Description TEXT,
    Target_Value DECIMAL(10,2),
    Target_Unit VARCHAR(30),
    Target_Date DATE,
    Created_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    Member_ID INT NOT NULL,
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID)
) ENGINE=InnoDB;

CREATE TABLE Gym_Equipment (
    Equipment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Equipment_Name VARCHAR(100) NOT NULL,
    Equipment_Type VARCHAR(60),
    Purchase_Date DATE,
    Location VARCHAR(100),
    Status VARCHAR(30) NOT NULL DEFAULT 'Available'
) ENGINE=InnoDB;

CREATE TABLE Equipment_Maintenance (
    Maintenance_ID INT AUTO_INCREMENT PRIMARY KEY,
    Maintenance_Date DATE NOT NULL,
    Maintenance_Type VARCHAR(60) NOT NULL,
    Description TEXT,
    Cost DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (Cost >= 0),
    Next_Maintenance_Date DATE,
    Equipment_ID INT NOT NULL,
    FOREIGN KEY (Equipment_ID)
        REFERENCES Gym_Equipment(Equipment_ID)
) ENGINE=InnoDB;

CREATE TABLE Payment (
    Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Payment_Date DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    Payment_Method VARCHAR(30) NOT NULL,
    Payment_Status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    Transaction_Reference VARCHAR(100) UNIQUE,
    Membership_ID INT NOT NULL,
    FOREIGN KEY (Membership_ID)
        REFERENCES Membership(Membership_ID)
) ENGINE=InnoDB;

USE FitnessDB;

SHOW TABLES;

INSERT INTO Member
(First_Name, Last_Name, Date_of_Birth, Gender, Phone, Email,
 Street, City, State, Postal_Code, Registration_Date)
VALUES
('Aarav','Sharma','2002-04-12','Male','9876500001',
 'aarav@example.com','Model Town','Chandigarh','Punjab','160001','2026-01-10'),
('Meera','Kaur','2001-08-20','Female','9876500002',
 'meera@example.com','Sector 22','Chandigarh','Punjab','160022','2026-02-05');
 
 INSERT INTO Trainer
(First_Name, Last_Name, Phone, Email, Specialization, Hire_Date)
VALUES
('Rahul','Verma','9876510001',
'rahul.trainer@example.com','Strength Training','2024-06-01');
SELECT * FROM Trainer;

INSERT INTO Membership_Plan
(Plan_Name, Duration_Months, Fee, Description)
VALUES
('Monthly Fitness',1,1500.00,'One month gym access'),
('Quarterly Fitness',3,4000.00,'Three month gym access');

SELECT * FROM Membership_Plan;

INSERT INTO Membership
(Member_ID, Plan_ID, Start_Date, End_Date)
VALUES
(1,1,'2026-11-01','2026-11-30'),
(2,2,'2026-11-01','2027-01-31');

INSERT INTO Exercise
(Exercise_Name, Muscle_Group, Exercise_Type, Difficulty_Level, Description)
VALUES
('Push Up','Chest','Bodyweight','Beginner','Upper body exercise'),
('Squat','Legs','Bodyweight','Beginner','Lower body exercise');

INSERT INTO Workout_Plan
(Plan_Name, Created_Date, Start_Date, End_Date,
 Trainer_ID, Member_ID)
VALUES
('Weight Training','2026-10-25','2026-11-01','2027-01-31',1,1),
('General Fitness','2026-10-25','2026-11-01','2027-01-31',1,2);

INSERT INTO Workout_Plan_Exercise
(Workout_Plan_ID, Exercise_ID, Sets, Repetitions, Sequence_Order, Rest_Duration)
VALUES
(1,1,3,12,1,60),
(1,2,3,15,2,60),
(2,1,2,10,1,45),
(2,2,2,12,2,45);

INSERT INTO Training_Session
(Session_Date, Start_Time, Duration_Minutes, Session_Type,
 Notes, Member_ID, Trainer_ID)
VALUES
('2026-11-17','07:00:00',45,
'Personal Training','Introductory session',1,1);

INSERT INTO Attendance
(Attendance_Date, Check_In_Time, Check_Out_Time, Member_ID)
VALUES
('2026-11-17','06:50:00','08:00:00',1);

INSERT INTO Fitness_Goal
(Goal_Type, Description, Target_Value, Target_Unit,
 Target_Date, Created_Date, Member_ID)
VALUES
('Weight','Target body weight',65.00,'kg',
 '2027-02-01','2026-11-01',1);
 
 INSERT INTO Gym_Equipment
(Equipment_Name, Equipment_Type, Purchase_Date, Location)
VALUES
('Treadmill A','Cardio','2025-05-10','Cardio Zone');

INSERT INTO Equipment_Maintenance
(Maintenance_Date, Maintenance_Type, Description, Cost,
 Next_Maintenance_Date, Equipment_ID)
VALUES
('2026-10-20','Routine Service','Belt inspection',
 500.00,'2027-04-20',1);
 
 INSERT INTO Payment
(Payment_Date, Amount, Payment_Method, Payment_Status,
 Transaction_Reference, Membership_ID)
VALUES
('2026-11-01',1500.00,'UPI','Paid','TXN-FC-1001',1),
('2026-11-01',4000.00,'Card','Paid','TXN-FC-1002',2);

SELECT
    m.Member_ID,
    m.First_Name,
    m.Last_Name,
    mp.Plan_Name,
    ms.Start_Date,
    ms.End_Date
FROM Membership ms
JOIN Member m
    ON ms.Member_ID = m.Member_ID
JOIN Membership_Plan mp
    ON ms.Plan_ID = mp.Plan_ID;

SELECT wp.Workout_Plan_ID, wp.Plan_Name,
CONCAT(t.First_Name,' ',t.Last_Name) AS Trainer_Name,
CONCAT(m.First_Name,' ',m.Last_Name) AS Member_Name
FROM Workout_Plan wp
JOIN Trainer t ON wp.Trainer_ID = t.Trainer_ID
JOIN Member m ON wp.Member_ID = m.Member_ID;

SELECT wp.Plan_Name, e.Exercise_Name, wpe.Sets, wpe.Repetitions,
wpe.Sequence_Order, wpe.Rest_Duration
FROM Workout_Plan_Exercise wpe
JOIN Workout_Plan wp ON wpe.Workout_Plan_ID = wp.Workout_Plan_ID
JOIN Exercise e ON wpe.Exercise_ID = e.Exercise_ID
ORDER BY wp.Workout_Plan_ID, wpe.Sequence_Order;

SELECT p.Payment_ID, p.Payment_Date, p.Amount, p.Payment_Status,
mem.First_Name, mem.Last_Name, ms.Membership_ID
FROM Payment p
JOIN Membership ms ON p.Membership_ID = ms.Membership_ID
JOIN Member mem ON ms.Member_ID = mem.Member_ID;

SELECT s.Session_Date, s.Start_Time, s.Session_Type,
CONCAT(mem.First_Name,' ',mem.Last_Name) AS Member_Name,
CONCAT(t.First_Name,' ',t.Last_Name) AS Trainer_Name
FROM Training_Session s
JOIN Member mem ON s.Member_ID = mem.Member_ID
JOIN Trainer t ON s.Trainer_ID = t.Trainer_ID;

SHOW TABLES;

SELECT COUNT(*) AS Orphan_Memberships
FROM Membership ms
LEFT JOIN Member m ON ms.Member_ID = m.Member_ID
WHERE m.Member_ID IS NULL;

SELECT COUNT(*) AS Orphan_Payments
FROM Payment p
LEFT JOIN Membership ms ON p.Membership_ID = ms.Membership_ID
WHERE ms.Membership_ID IS NULL;

SELECT COUNT(*) AS Orphan_Workout_Exercises
FROM Workout_Plan_Exercise x
LEFT JOIN Workout_Plan wp
    ON x.Workout_Plan_ID = wp.Workout_Plan_ID
LEFT JOIN Exercise e
    ON x.Exercise_ID = e.Exercise_ID
WHERE wp.Workout_Plan_ID IS NULL
   OR e.Exercise_ID IS NULL;
   
SELECT 'Member' AS Table_Name, COUNT(*) AS Rows_Count FROM Member
UNION ALL SELECT 'Trainer', COUNT(*) FROM Trainer
UNION ALL SELECT 'Membership_Plan', COUNT(*) FROM Membership_Plan
UNION ALL SELECT 'Membership', COUNT(*) FROM Membership
UNION ALL SELECT 'Workout_Plan', COUNT(*) FROM Workout_Plan
UNION ALL SELECT 'Exercise', COUNT(*) FROM Exercise
UNION ALL SELECT 'Workout_Plan_Exercise', COUNT(*) FROM Workout_Plan_Exercise
UNION ALL SELECT 'Training_Session', COUNT(*) FROM Training_Session
UNION ALL SELECT 'Attendance', COUNT(*) FROM Attendance
UNION ALL SELECT 'Fitness_Goal', COUNT(*) FROM Fitness_Goal
UNION ALL SELECT 'Gym_Equipment', COUNT(*) FROM Gym_Equipment
UNION ALL SELECT 'Equipment_Maintenance', COUNT(*) FROM Equipment_Maintenance
UNION ALL SELECT 'Payment', COUNT(*) FROM Payment;

INSERT INTO Member
(Member_ID, First_Name, Last_Name, Registration_Date, Email)
VALUES
(1, 'Test', 'User', '2026-11-18', 'aarav@example.com');

INSERT INTO Membership
(Member_ID, Plan_ID, Start_Date, End_Date)
VALUES
(999, 1, '2026-11-01', '2026-11-30');

INSERT INTO Membership_Plan
(Plan_Name, Duration_Months, Fee)
VALUES
('Invalid Plan', 1, -100);

SHOW CREATE TABLE Membership;

SHOW CREATE TABLE Workout_Plan_Exercise;



-- CURSOR QUESTION 1: MEMBER-WISE ATTENDANCE SUMMARY
USE FitnessDB;
DELIMITER $$
CREATE PROCEDURE sp_member_attendance_summary()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_member_id INT;
    DECLARE v_first_name VARCHAR(50);
    DECLARE v_last_name VARCHAR(50);
    DECLARE v_attendance_count INT DEFAULT 0;

    DECLARE cur_members CURSOR FOR
        SELECT Member_ID, First_Name, Last_Name
        FROM Member
        ORDER BY Member_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS tmp_member_attendance;
        SELECT 'Error while preparing attendance summary.' AS Message;
    END;

    DROP TEMPORARY TABLE IF EXISTS tmp_member_attendance;

    CREATE TEMPORARY TABLE tmp_member_attendance (
        Member_ID INT,
        Member_Name VARCHAR(120),
        Attendance_Count INT
    );

    OPEN cur_members;

    member_loop: LOOP
        FETCH cur_members
        INTO v_member_id, v_first_name, v_last_name;

        IF v_done = 1 THEN
            LEAVE member_loop;
        END IF;

        SELECT COUNT(*) INTO v_attendance_count
        FROM Attendance
        WHERE Member_ID = v_member_id;

        INSERT INTO tmp_member_attendance
        VALUES (
            v_member_id,
            CONCAT(v_first_name, ' ', v_last_name),
            v_attendance_count
        );
    END LOOP;

    CLOSE cur_members;

    SELECT * FROM tmp_member_attendance;

END$$

DELIMITER ;

-- EXECUTION
CALL sp_member_attendance_summary();


-- CURSOR QUESTION 2: UPCOMING EQUIPMENT MAINTENANCE REPORT

USE FitnessDB;

DELIMITER $$

CREATE PROCEDURE sp_upcoming_maintenance_report()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_equipment_id INT;
    DECLARE v_equipment_name VARCHAR(100);
    DECLARE v_maintenance_date DATE;
    DECLARE v_next_date DATE;
    DECLARE v_cost DECIMAL(10,2);

    DECLARE cur_maintenance CURSOR FOR
        SELECT ge.Equipment_ID, ge.Equipment_Name,
               em.Maintenance_Date, em.Next_Maintenance_Date, em.Cost
        FROM Gym_Equipment ge
        INNER JOIN Equipment_Maintenance em
            ON ge.Equipment_ID = em.Equipment_ID
        WHERE em.Next_Maintenance_Date BETWEEN CURDATE()
            AND DATE_ADD(CURDATE(), INTERVAL 180 DAY)
        ORDER BY em.Next_Maintenance_Date;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS tmp_upcoming_maintenance;
        SELECT 'Error while preparing maintenance report.' AS Message;
    END;

    DROP TEMPORARY TABLE IF EXISTS tmp_upcoming_maintenance;

    CREATE TEMPORARY TABLE tmp_upcoming_maintenance (
        Equipment_ID INT,
        Equipment_Name VARCHAR(100),
        Last_Maintenance_Date DATE,
        Next_Maintenance_Date DATE,
        Maintenance_Cost DECIMAL(10,2)
    );

    OPEN cur_maintenance;

    maintenance_loop: LOOP
        FETCH cur_maintenance
        INTO v_equipment_id, v_equipment_name,
             v_maintenance_date, v_next_date, v_cost;

        IF v_done = 1 THEN
            LEAVE maintenance_loop;
        END IF;

        INSERT INTO tmp_upcoming_maintenance
        VALUES (
            v_equipment_id, v_equipment_name,
            v_maintenance_date, v_next_date, v_cost
        );
    END LOOP;

    CLOSE cur_maintenance;

    SELECT Equipment_ID, Equipment_Name,
           Last_Maintenance_Date,
           Next_Maintenance_Date, Maintenance_Cost
    FROM tmp_upcoming_maintenance
    ORDER BY Next_Maintenance_Date;

END$$

DELIMITER ;

-- EXECUTION
CALL sp_upcoming_maintenance_report();


-- STORED PROCEDURE QUESTION 1: ADD A MEMBERSHIP

USE FitnessDB;

DELIMITER $$

CREATE PROCEDURE sp_add_membership(
    IN p_member_id INT,
    IN p_plan_id INT,
    IN p_start_date DATE,
    IN p_end_date DATE,
    OUT p_membership_id INT,
    OUT p_message VARCHAR(150)
)
BEGIN
    DECLARE v_member_count INT DEFAULT 0;
    DECLARE v_plan_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_membership_id = NULL;
        SET p_message = 'Membership could not be added. Check input values and database constraints.';
    END;

    SET p_membership_id = NULL;
    SET p_message = '';

    START TRANSACTION;

    IF p_start_date IS NULL OR p_end_date IS NULL
       OR p_end_date < p_start_date THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid membership dates.';
    END IF;

    SELECT COUNT(*) INTO v_member_count
    FROM Member
    WHERE Member_ID = p_member_id;

    SELECT COUNT(*) INTO v_plan_count
    FROM Membership_Plan
    WHERE Plan_ID = p_plan_id;

    IF v_member_count = 0 OR v_plan_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Member or membership plan does not exist.';
    END IF;

    INSERT INTO Membership
        (Member_ID, Plan_ID, Start_Date, End_Date, Status)
    VALUES
        (p_member_id, p_plan_id, p_start_date, p_end_date, 'Active');

    SET p_membership_id = LAST_INSERT_ID();
    SET p_message = 'Membership added successfully.';

    COMMIT;
END$$

DELIMITER ;

-- EXECUTION

SET @new_membership_id = NULL;
SET @result_message = '';

CALL sp_add_membership(
    1, 1, '2026-12-17', '2027-01-17',
    @new_membership_id, @result_message
);

SELECT @new_membership_id AS Membership_ID,
       @result_message AS Message;


-- STORED PROCEDURE QUESTION 2: RECORD A MEMBERSHIP PAYMENT

USE FitnessDB;

DELIMITER $$

CREATE PROCEDURE sp_record_payment(
    IN p_membership_id INT,
    IN p_amount DECIMAL(10,2),
    IN p_payment_method VARCHAR(30),
    IN p_transaction_reference VARCHAR(100),
    OUT p_payment_id INT,
    OUT p_message VARCHAR(150)
)
BEGIN
    DECLARE v_membership_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_payment_id = NULL;
        SET p_message = 'Payment could not be recorded. Check input values and constraints.';
    END;

    SET p_payment_id = NULL;
    SET p_message = '';

    START TRANSACTION;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment amount must be greater than zero.';
    END IF;

    IF p_payment_method IS NULL OR TRIM(p_payment_method) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment method is required.';
    END IF;

    SELECT COUNT(*) INTO v_membership_count
    FROM Membership
    WHERE Membership_ID = p_membership_id;

    IF v_membership_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Membership does not exist.';
    END IF;

    INSERT INTO Payment
        (Payment_Date, Amount, Payment_Method, Payment_Status,
         Transaction_Reference, Membership_ID)
    VALUES
        (CURDATE(), p_amount, p_payment_method, 'Paid',
         p_transaction_reference, p_membership_id);

    SET p_payment_id = LAST_INSERT_ID();
    SET p_message = 'Payment recorded successfully.';

    COMMIT;
END$$

DELIMITER ;

-- EXECUTION

SET @new_payment_id = NULL;
SET @payment_message = '';

CALL sp_record_payment(
    1, 1500.00, 'UPI', 'TXN-DEMO-001',
    @new_payment_id, @payment_message
);

SELECT @new_payment_id AS Payment_ID,
       @payment_message AS Message;


-- FUNCTION QUESTION 1: CALCULATE MEMBER AGE

USE FitnessDB;

DELIMITER $$

CREATE FUNCTION fn_member_age(p_member_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_date_of_birth DATE DEFAULT NULL;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_date_of_birth = NULL;

    SELECT Date_of_Birth
    INTO v_date_of_birth
    FROM Member
    WHERE Member_ID = p_member_id;

    IF v_date_of_birth IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN TIMESTAMPDIFF(YEAR, v_date_of_birth, CURDATE());
END$$

DELIMITER ;

-- EXECUTION

SELECT Member_ID, First_Name,
       fn_member_age(Member_ID) AS Age
FROM Member;


-- FUNCTION QUESTION 2: CALCULATE MEMBERSHIP DURATION IN DAYS

USE FitnessDB;

DELIMITER $$

CREATE FUNCTION fn_membership_duration_days(p_membership_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_start_date DATE DEFAULT NULL;
    DECLARE v_end_date DATE DEFAULT NULL;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    BEGIN
        SET v_start_date = NULL;
        SET v_end_date = NULL;
    END;

    SELECT Start_Date, End_Date
    INTO v_start_date, v_end_date
    FROM Membership
    WHERE Membership_ID = p_membership_id;

    IF v_start_date IS NULL OR v_end_date IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN DATEDIFF(v_end_date, v_start_date);
END$$

DELIMITER ;

-- EXECUTION

SELECT Membership_ID,
       fn_membership_duration_days(Membership_ID) AS Duration_Days
FROM Membership;

-- TRIGGER QUESTION 1: VALIDATE ATTENDANCE CHECK-OUT TIME

USE FitnessDB;

DELIMITER $$

CREATE TRIGGER trg_validate_attendance_checkout
BEFORE UPDATE ON Attendance
FOR EACH ROW
BEGIN
    IF NEW.Check_Out_Time IS NOT NULL
       AND NEW.Check_Out_Time < NEW.Check_In_Time THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Check-out time cannot be earlier than check-in time.';
    END IF;
END$$

DELIMITER ;

-- TRIGGER QUESTION 2: PAYMENT AUDIT ENTRY AFTER INSERT

USE FitnessDB;

CREATE TABLE IF NOT EXISTS Payment_Audit (
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Payment_ID INT NOT NULL,
    Membership_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Status VARCHAR(30) NOT NULL,
    Action_Type VARCHAR(20) NOT NULL,
    Action_Time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

DELIMITER $$

CREATE TRIGGER trg_payment_after_insert
AFTER INSERT ON Payment
FOR EACH ROW
BEGIN
    INSERT INTO Payment_Audit
    (Payment_ID, Membership_ID, Amount, Payment_Status, Action_Type)
    VALUES
    (NEW.Payment_ID, NEW.Membership_ID, NEW.Amount,
     NEW.Payment_Status, 'INSERT');
END$$

DELIMITER ;