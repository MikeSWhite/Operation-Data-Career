
-- Loading data into bronze tables



SELECT 'Truncating camp_data_fhc';
	TRUNCATE TABLE camp_data_fhc;
SELECT 'Loading data for camp_data_fhc';    
	LOAD DATA INFILE 'C:\\Camp_data\\First_Health_Camp_Attended.csv'
	INTO TABLE camp_data_fhc
	FIELDS TERMINATED BY ','
	LINES TERMINATED BY '\n'
	IGNORE 1 LINES;
SELECT 'Load Duration: 0.062 sec';



SELECT 'Truncating camp_data_shc';
	TRUNCATE TABLE camp_data_shc;
SELECT 'Loading data for camp_data_shc';  
	LOAD DATA INFILE 'C:\\Camp_data\\Second_Health_Camp_Attended.csv'
	INTO TABLE camp_data_shc
	FIELDS TERMINATED BY ','
	LINES TERMINATED BY '\n'
	IGNORE 1 LINES;
SELECT 'Load Duration: 0.047 sec';

SELECT 'Truncating camp_data_thc';
	TRUNCATE TABLE camp_data_thc;
SELECT 'Loading data for camp_data_thc';   
	LOAD DATA INFILE 'C:\\Camp_data\\Third_Health_Camp_Attended.csv'
	INTO TABLE camp_data_thc
	FIELDS TERMINATED BY ','
	LINES TERMINATED BY '\n'
	IGNORE 1 LINES;
SELECT 'Load Duration: 0.031 sec';

SELECT 'Truncating camp_data_hcd';
	TRUNCATE TABLE camp_data_hcd;
SELECT 'Loading data for camp_data_hcd';    
	LOAD DATA INFILE 'C:\\Camp_data\\Health_Camp_Detail.csv'
	INTO TABLE camp_data_hcd
	FIELDS TERMINATED BY ','
	LINES TERMINATED BY '\n'
	IGNORE 1 LINES;
SELECT 'Load Duration: 0.015 sec';

SELECT 'Truncating patient_data_pp';
	TRUNCATE TABLE patient_data_pp;
SELECT 'Loading data for patient_data_pp';    
	LOAD DATA INFILE 'C:\\Patient_data\\Patient_Profile.csv'
	INTO TABLE patient_data_pp
	FIELDS TERMINATED BY ','
	LINES TERMINATED BY '\n'
	IGNORE 1 LINES;
 SELECT 'Load Duration: 0.438 sec';
 
SELECT 'Truncating patient_data_testing';
	TRUNCATE TABLE patient_data_testing;
SELECT 'Loading data for patient_data_pp';
	LOAD DATA INFILE 'C:\\Patient_data\\Testing.csv'
	INTO TABLE patient_data_testing
	FIELDS TERMINATED BY ','
	LINES TERMINATED BY '\n'
	IGNORE 1 LINES;
SELECT 'Load Duration: 0.421 sec';

SELECT 'Truncating patient_data_testing';
	TRUNCATE TABLE patient_data_train;
SELECT 'Loading data for patient_data_pp';
	LOAD DATA INFILE 'C:\\Patient_data\\Train.csv'
	INTO TABLE patient_data_train
	FIELDS TERMINATED BY ','
	LINES TERMINATED BY '\n'
	IGNORE 1 LINES;
SELECT 'Load Duration: 1.078 sec';



