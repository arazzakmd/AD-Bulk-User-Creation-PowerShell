# Active Directory Bulk User Creation PowerShell Script

This repository contains a PowerShell script and a sample CSV file to automate bulk user creation in On-Premises Active Directory (AD DS).

## 📌 Prerequisites
1. Windows Server with Active Directory Domain Services (AD DS) role installed.
2. Active Directory PowerShell Module (`ActiveDirectory` module).
3. PowerShell executed with **Administrator** privileges.
4. Target Organizational Unit (OU) must already exist in Active Directory.

---

## 📁 Repository Structure
- `users.csv`: Sample CSV template with user details.
- `Create-ADUsers.ps1`: The main PowerShell automation script.
- `README.md` / `README.txt`: Documentation and usage instructions.

---

## 📊 CSV Template Format (`users.csv`)
Create a CSV file named `users.csv` at `C:\ADUsers\users.csv` (or update the path in the script) with the following header and structure:

```csv
FirstName,LastName,Username,Title,Department
Rahim,Uddin,rahim.uddin,IT Specialist,IT Department
Karim,Hassan,karim.hassan,Network Engineer,IT Department
Tanvir,Ahmed,tanvir.ahmed,System Administrator,IT Department
Nusrat,Jahan,nusrat.jahan,IT Support Lead,IT Department
Sabbir,Khan,sabbir.khan,DevOps Engineer,IT Department
Sadia,Islam,sadia.islam,Database Administrator,IT Department
Arif,Chowdhury,arif.chowdhury,Security Analyst,IT Department
Mehedi,Hasan,mehedi.hasan,Cloud Specialist,IT Department
Farhana,Yasmin,farhana.yasmin,IT Technician,IT Department
Kamrul,Laskar,kamrul.laskar,Infrastructure Manager,IT Department
```

---

## 🚀 How to Run the Script

1. **Prepare the CSV File**: Place your `users.csv` in `C:\ADUsers\users.csv`.
2. **Open PowerShell**: Launch PowerShell as **Administrator** on your Domain Controller.
3. **Execute Script**: Run the script using the command:
   ```powershell
   .\Create-ADUsers.ps1
   ```

---

## ⚙️ Script Variables
You can customize the following variables inside `Create-ADUsers.ps1`:

- `$CsvPath`: Path to the input CSV file (Default: `"C:\ADUsers\users.csv"`).
- `$DomainName`: Your Active Directory domain name (Default: `"dokan-bd.com"`).
- `$OU`: Distinguished Name (DN) of target OU (Default: `"OU=IT Department,DC=dokan-bd,DC=com"`).
- `$Password`: Default initial password for created users (Default: `"DemoUser@2026!"`).

---

## 🔒 Security Note
Change the default password (`DemoUser@2026!`) in the script before running it in a production environment.
