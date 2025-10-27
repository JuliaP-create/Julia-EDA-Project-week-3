-- Step 1: Rename all columns
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field1 TO Gender;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field2 TO Age;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field3 TO Height;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field4 TO Weight;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field5 TO family_history_with_overweight;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field6 TO FAVC;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field7 TO FCVC;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field8 TO NCP;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field9 TO CAEC;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field10 TO SMOKE;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field11 TO CH2O;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field12 TO SCC;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field13 TO FAF;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field14 TO TUE;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field15 TO CALC;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field16 TO MTRANS;
ALTER TABLE ObesityDataSet_raw_and_data_sinthetic RENAME COLUMN field17 TO NObeyesdad;

-- Step 2: Delete the header row
DELETE FROM ObesityDataSet_raw_and_data_sinthetic
WHERE Gender = 'Gender' 
  AND Age = 'Age' 
  AND Weight = 'Weight';

-- Step 3: Convert numeric columns to appropriate data types
-- Create a new table with correct data types for analysis
CREATE TABLE ObesityDataSet_clean (
    Gender TEXT,
    Age REAL,
    Height REAL,
    Weight REAL,
    family_history_with_overweight TEXT,
    FAVC TEXT,
    FCVC INTEGER,
    NCP INTEGER,
    CAEC TEXT,
    SMOKE TEXT,
    CH2O INTEGER,
    SCC TEXT,
    FAF INTEGER,
    TUE INTEGER,
    CALC TEXT,
    MTRANS TEXT,
    NObeyesdad TEXT
);

-- Copy data from original table with proper type conversions
INSERT INTO ObesityDataSet_clean
SELECT 
    Gender,
    CAST(Age AS REAL),
    CAST(Height AS REAL),
    CAST(Weight AS REAL),
    family_history_with_overweight,
    FAVC,
    CAST(ROUND(FCVC) AS INTEGER),
    CAST(ROUND(NCP) AS INTEGER),
    CAEC,
    SMOKE,
    CAST(ROUND(CH2O) AS INTEGER),
    SCC,
    CAST(ROUND(FAF) AS INTEGER),
    CAST(ROUND(TUE) AS INTEGER),
    CALC,
    MTRANS,
    NObeyesdad
FROM ObesityDataSet_raw_and_data_sinthetic;

-- Verify the new table
SELECT COUNT(*) as total_rows FROM ObesityDataSet_clean;

-- Test query: Check that sorting now works correctly
SELECT Gender, Weight 
FROM ObesityDataSet_clean 
ORDER BY Weight DESC 
LIMIT 10;

-- Query 1: Select all the details ordered by weight (descending), limit to 20 rows
SELECT * 
FROM ObesityDataSet_clean 
ORDER BY Weight DESC
LIMIT 20;

-- Query 2: Calculate the count for each obesity level according to the gender
SELECT NObeyesdad AS 'Obesity_Level', Gender, COUNT(Gender) AS 'Number_of_individuals'
FROM ObesityDataSet_clean
GROUP BY NObeyesdad, Gender;

-- Query 3: Calculate the average, max, and minimal weight and height level according to the gender
SELECT Gender, 
	   AVG(Weight) AS 'Mean_Weight (kg)',
	   MAX(Weight) AS 'Max_Weight (kg)',
	   MIN(Weight) AS 'Min_Weight (kg)',
	   AVG(Height) AS 'Mean_Height (m)',
	   MAX(Height) AS 'Max_Height (m)',
	   MIN(Height) AS 'Min_Height (m)'
FROM ObesityDataSet_clean 
GROUP BY Gender;

-- Query 4: Add an additional column BMI to the TABLE and show 10 largest values
-- Step 1: Create empty column
ALTER TABLE ObesityDataSet_clean ADD COLUMN BMI REAL;
-- Step 2: Calculate and store BMI values
UPDATE ObesityDataSet_clean
SET BMI = Weight / (Height * Height);
--Step 3: Provide 10 largest BMI values
SELECT BMI, Gender, Age, 'Largest' AS Category
FROM ObesityDataSet_clean
ORDER BY BMI DESC
LIMIT 10;

-- Query 5: Count number of events for each group within FCVC category for males and females
SELECT FCVC AS 'Eating Vegetables', COUNT(*) AS 'Number of individuals', Gender, AVG(Age), AVG(BMI)
FROM ObesityDataSet_clean
GROUP BY FCVC, Gender;

-- Query 6: Count groups within the categories: family_with history for males and females
SELECT family_history_with_overweight, COUNT(*) AS 'Number of individuals', Gender, AVG(BMI)
FROM ObesityDataSet_clean
GROUP BY family_history_with_overweight, Gender;

-- Query 7: Create a new column, where the 'NObeysedad' category will be "transferred" to a scale between 1 to 6, where 1 is 'insufficient_weight' and 6 is 'obesity_type_III'
ALTER TABLE ObesityDataSet_clean ADD COLUMN Obesity_Level INT;
UPDATE ObesityDataSet_clean
SET Obesity_Level = CASE 
    WHEN NObeyesdad = 'Insufficient_Weight' THEN 1
    WHEN NObeyesdad = 'Normal_Weight' THEN 2
    WHEN NObeyesdad = 'Overweight_Level_I' THEN 3
    WHEN NObeyesdad = 'Overweight_Level_II' THEN 4
    WHEN NObeyesdad = 'Obesity_Type_I' THEN 5
    WHEN NObeyesdad = 'Obesity_Type_II' THEN 6
    WHEN NObeyesdad = 'Obesity_Type_III' THEN 7
    ELSE NULL
END;
-- Verify the result
SELECT NObeyesdad, Obesity_Level, COUNT(*) as count
FROM ObesityDataSet_clean
GROUP BY NObeyesdad, Obesity_Level
ORDER BY Obesity_Level;

-- Query 8: Check for minimal and maximal BMIs for each value in the new column 
SELECT NObeyesdad, Obesity_Level, MIN(BMI), MAX(BMI)
FROM ObesityDataSet_clean
GROUP BY Obesity_Level;

-- Query 9: Check which transport and how many men and women with BMI above 30 use
SELECT Gender, MTRANS AS 'Transport Preference', COUNT(*), MIN(BMI)
FROM ObesityDataSet_clean
WHERE BMI>30
GROUP BY MTRANS, Gender;

-- Query 10: Check the avearge, min and max amount of water drunk (CH2O) for each obesity level for males and females
SELECT NObeyesdad AS 'Obesity Level',
	   Gender,
	   AVG(CH2O) AS 'Mean amount of water per day (l)',
	   MIN(CH2O) AS 'Min amount of water per day (l)',
	   MAX(CH2O) AS 'Max amount of water per day (l)'
FROM ObesityDataSet_clean
GROUP BY NObeyesdad, Gender