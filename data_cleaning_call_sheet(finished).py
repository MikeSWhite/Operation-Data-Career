import pandas as pd


df = pd.read_excel(r"C:\\Camp_data\\Customer Call List.xlsx")


# droping duplicates
df = df.drop_duplicates()

# droping columns we dont need
df = df.drop(columns=["Not_Useful_Column"])

# cleaning the last_name column
df["Last_Name"] = df["Last_Name"].str.lstrip("...") # strips away the designated symbols depending on the side designated 
df["Last_Name"] = df["Last_Name"].str.lstrip("/")
df["Last_Name"] = df["Last_Name"].str.rstrip("_")

# standardizing phone numbers
df["Phone_Number"] = df["Phone_Number"].str.replace('[^a-zA-Z0-9]', '', regex=True) # eliminates any non numerical characters

df["Phone_Number"] = df["Phone_Number"].apply(lambda x: str(x)) # changes all the data in the "Phone Numbers column" to a string

df["Phone_Number"] = df["Phone_Number"].apply(lambda x: x[0:3] + '-' + x[3:6] + '-' + x[6:10]) # adds daches to the phone njumbers as designated by the numbers in the brackets

df["Phone_Number"] = df["Phone_Number"].str.replace('nan--', '') # replacing unwanted data with blanks to make data more uniform
df["Phone_Number"] = df["Phone_Number"].str.replace('Na--', '')

# seperating address column
df[["Street_Address", "State", "zip_code"]] = df["Address"].str.split(',', n=2, expand=True)

# standardize "paying customer" and "Do_Not_Contact" responces
df["Paying Customer"] = df["Paying Customer"].str.replace('Yes', 'Y')
df["Paying Customer"] = df["Paying Customer"].str.replace('No', 'N')
df["Do_Not_Contact"] = df["Do_Not_Contact"].str.replace('No', 'N')
df["Do_Not_Contact"] = df["Do_Not_Contact"].str.replace('Yes', 'Y')

# removing missing data values
df = df.replace('N/a', '')
df = df.fillna('') # fills in missing data with whatever is designated

# dropping rows that do not want to be called
for x in df.index:
    if df.loc[x, "Do_Not_Contact"] == 'Y':
        df.drop(x, inplace=True)

# same for rows where we dont have a phone number
for x in df.index:
    if df.loc[x, "Phone_Number"] == '':
        df.drop(x, inplace=True)
# another way to drop null values = 
# df.dropna(subset="Phone_number"), inplace=True


# resetting the index to cut down on confusion
df = df.reset_index(drop=True)

# dropping the zip_code column because its blank now
df = df.drop(columns=["zip_code"])

# Dropping address because ite been split up
df = df.drop(columns=["Address"])

print(df)