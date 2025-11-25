
-- Loading bronze tables


DROP TABLE IF EXISTS bronze.Camp_data_FHC;
CREATE TABLE bronze.Camp_data_FHC (
	Patient_id INT,
    health_camp_id INT,
    donation INT,
    health_score VARCHAR(255),
    unknown_column VARCHAR(255)
    );
    
DROP TABLE IF EXISTS bronze.Camp_data_SHC;  
CREATE TABLE bronze.Camp_data_SHC (
	Patient_id INT,
    health_camp_id INT,
    health_score VARCHAR(255)
    ); 
    
DROP TABLE IF EXISTS bronze.Camp_data_HCD;    
CREATE TABLE bronze.Camp_data_HCD (
    health_camp_id INT,
    Camp_start_date VARCHAR(255),
    Camp_end_date VARCHAR(255),
    Catagory1 TEXT,
    Catagory2 TEXT,
    Catagory3 INT
    );
    

DROP TABLE IF EXISTS bronze.Camp_data_THC;   
CREATE TABLE bronze.Camp_data_THC (
	Patient_id INT,
    health_camp_id INT,
    Num_of_stall_visited INT,
    Last_stall_visited INT
    );

DROP TABLE IF EXISTS bronze.Patient_data_PP;   
CREATE TABLE bronze.Patient_data_PP (
	Patient_id INT,
    Online_follower INT,
    Linkedin_shared INT,
    Twitter_shared INT,
    Facebook_shared INT,
    Income VARCHAR(255),
    Education_score VARCHAR(255),
    Age VARCHAR(255),
    First_interaction VARCHAR(255),
    City_Type TEXT,
    Employer_catagory VARCHAR(65)
    );

DROP TABLE IF EXISTS bronze.Patient_data_Train;   
CREATE TABLE bronze.Patient_data_Train (
	Patient_id INT,
    health_camp_id INT,
    Registration_date VARCHAR(255) ,
    VAR1 INT,
    VAR2 INT,
    VAR3 INT,
    VAR4 INT,
    VAR5 INT
    );

DROP TABLE IF EXISTS bronze.Patient_data_Testing;   
CREATE TABLE bronze.Patient_data_Testing (
	Patient_id INT,
    Health_camp_id INT,
    Registration_date VARCHAR(255),
    VAR1 INT,
    VAR2 INT,
    VAR3 INT,
    VAR4 INT,
    VAR5 INT
    );