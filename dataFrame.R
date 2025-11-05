# Create Data Frame and Display Duplicated and Unique Rows
numbers <- c(1, 2, 3, 4, 2, 3)
letters_vec <- c("A", "B", "C", "D", "B", "C")
df <- data.frame(Number = numbers, Letter = letters_vec)

cat("\nOriginal Data Frame:\n")
print(df)

cat("\nDuplicated Rows:\n")
print(df[duplicated(df), ])

cat("\nUnique Rows:\n")
print(unique(df))

# Employee Data Frame and Sorting
employees <- data.frame(
  ID = c(105, 102, 104, 101, 103),
  Name = c("Chinmay", "Darshan", "Abhishek", "Harshal", "Ravi"),
  Age = c(24, 23, 25, 22, 24),
  Salary = c(30000, 28000, 35000, 25000, 32000)
)

cat("\nEmployee Data Frame:\n")
print(employees)

sorted_employees <- employees[order(employees$ID), ]
cat("\nEmployees Sorted by ID:\n")
print(sorted_employees)

# Compare Two Data Frames to Find Difference
df1 <- data.frame(ID = c(1, 2, 3, 4, 5),
                  Name = c("A", "B", "C", "D", "E"))
df2 <- data.frame(ID = c(3, 4, 5, 6, 7),
                  Name = c("C", "D", "E", "F", "G"))

cat("\nFirst Data Frame:\n")
print(df1)

cat("\nSecond Data Frame:\n")
print(df2)

diff_rows <- df1[!(df1$ID %in% df2$ID), ]
cat("\nElements in first Data Frame not in second:\n")
print(diff_rows)

# Extract Specific Rows and Columns
students <- data.frame(
  RollNo = c(1, 2, 3, 4, 5),
  Name = c("Ajay", "Vijay", "Sagar", "Ramesh", "Mahesh"),
  Marks = c(85, 90, 78, 88, 92)
)

cat("\nOriginal Student Data Frame:\n")
print(students)

extracted_data <- students[c(3, 5), c(1, 3)]
cat("\nExtracted 3rd & 5th Rows with 1st & 3rd Columns:\n")
print(extracted_data)
