

LOAD DATA INFILE 'P:\Evaluation\SOCAT 2021 TANF & Network\SOCAT_N\For Mike\Data Portfolio\Data warehouse Project\Train\Camp_data\Health_Camp_Detail.csv'
INTO TABLE camp_data_hcd
IGNORE 1 LINES;

SHOW VARIABLES LIKE "secure_file_priv";