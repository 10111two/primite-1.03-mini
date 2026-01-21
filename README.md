# Experimental Data Integrity Verification of Primite 1.03-Mini Demonstrations  

This repository provides cryptographic verification tools and integrity reports for six experiments of Primite 1.03 Mini, ensuring that experimental datasets have not been tampered with since their creation during recorded demonstrations.  

## Overview  
All experiments were screenrecorded, with cryptographic hashes generated in real-time during the recordings. This repository enables independent reviewers to verify that the datasets distributed via Zenodo match exactly what was shown in the original video demonstrations.  

## Repository Contents  

├── VerifyIntegrity.ps1                   # PowerShell script for verification  
├── IntegrityReports.rar                 # Integrity reports for all 6 experiments  
├── random_stimuli_adaptrons.py  # Python script used to generate random stimuli & random Adaptrons Selected  
├── README.md                         # This file  
└── LICENSE                    


## Downloads  
### Required Files  
#### 1. Verification Script & Reports (This Repository)

        • Download VerifyIntegrity.ps1
        • Download IntegrityReports.rar
   
#### 2. Experimental Datasets (Zenodo)
&nbsp;&nbsp;&nbsp;&nbsp;• **DOI**: https://doi.org/10.5281/zenodo.18301131  
&nbsp;&nbsp;&nbsp;&nbsp;• **Direct Link**: https://zenodo.org/records/18301132  
&nbsp;&nbsp;&nbsp;&nbsp;• **File**: Datasets.rar (contains all 6 experiment datasets)  
#### 3. Video Demonstrations (YouTube)
&nbsp;&nbsp;&nbsp;&nbsp;• **Playlist**: https://youtube.com/playlist?list=PLmGv4G1eSSs4VinzjKMMcWHSIB2g0lfqn&si=MM09MhJr4-hbEQ1e  
&nbsp;&nbsp;&nbsp;&nbsp;• Master hashes are displayed during each experiment recording


## Directory Structure After Extraction  
After extracting both .rar files, your directory should look like:  
YourWorkingDirectory/  
├── VerifyIntegrity.ps1  
├── RandomStimuliGenerator.py  
├── Datasets/  
│   &nbsp;&nbsp;&nbsp;&nbsp;├── Experiment1/  
│   &nbsp;&nbsp;&nbsp;&nbsp;├── Experiment2/  
│   &nbsp;&nbsp;&nbsp;&nbsp;├── Experiment3/  
│   &nbsp;&nbsp;&nbsp;&nbsp;├── Experiment4/  
│   &nbsp;&nbsp;&nbsp;&nbsp;├── Experiment5/  
│   &nbsp;&nbsp;&nbsp;&nbsp;└── Experiment6/  
└── IntegrityReports/  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;├── Experiment1/  
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└──IntegrityReport.txt  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;├── Experiment2/  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└──IntegrityReport.txt  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;├── Experiment3/  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└──IntegrityReport.txt  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;├── Experiment4/  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└──IntegrityReport.txt  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;├── Experiment5/  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└──IntegrityReport.txt  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└── Experiment6/  
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;└──IntegrityReport.txt  


## System Requirements  
&nbsp;&nbsp;&nbsp;&nbsp;• Operating System: Windows 10/11  
&nbsp;&nbsp;&nbsp;&nbsp;• PowerShell: Version 5.1 or higher (pre-installed on Windows)  
&nbsp;&nbsp;&nbsp;&nbsp;• Disk Space: Approximately 1 GB for all datasets  
&nbsp;&nbsp;&nbsp;&nbsp;• Software: WinRAR, 7-Zip, or similar for extracting .rar files  


## Verification Instructions

### Step 1: Download All Required Files
1. Clone or download this GitHub repository
2. Download Datasets.rar from Zenodo (link above)
3. Extract both .rar files to the same working directory

### Step 2: Enable PowerShell Script Execution  
Open PowerShell as Administrator and run:  
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;```Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force```  
This only needs to be done once on your system.

### Step 3: Verify Each Experiment  
Navigate to your working directory in PowerShell:  
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;```cd C:\Path\To\YourWorkingDirectory```  
Then verify each experiment individually:  
#### Experiment 1  
&nbsp;&nbsp;&nbsp;```.\VerifyIntegrity.ps1 -FolderPath ".\Datasets\Experiment1" -ReportPath ".\IntegrityReports\Experiment1.\IntegrityReport.txt"```  
#### Experiment 2  
&nbsp;&nbsp;&nbsp;```.\VerifyIntegrity.ps1 -FolderPath ".\Datasets\Experiment2" -ReportPath ".\IntegrityReports\Experiment2.\IntegrityReport.txt"```  
#### Experiment 3  
&nbsp;&nbsp;&nbsp;```.\VerifyIntegrity.ps1 -FolderPath ".\Datasets\Experiment3" -ReportPath ".\IntegrityReports\Experiment3.\IntegrityReport.txt"```  
#### Experiment 4  
&nbsp;&nbsp;&nbsp;```.\VerifyIntegrity.ps1 -FolderPath ".\Datasets\Experiment4" -ReportPath ".\IntegrityReports\Experiment4.\IntegrityReport.txt"```  
#### Experiment 5  
&nbsp;&nbsp;&nbsp;```.\VerifyIntegrity.ps1 -FolderPath ".\Datasets\Experiment5" -ReportPath ".\IntegrityReports\Experiment5.\IntegrityReport.txt"```  
#### Experiment 6  
&nbsp;&nbsp;&nbsp;```.\VerifyIntegrity.ps1 -FolderPath ".\Datasets\Experiment6" -ReportPath ".\IntegrityReports\Experiment6.\IntegrityReport.txt"```  

### Step 4: Interpret Results  
Each verification will produce one of two results:  
#### ✓ VERIFICATION PASSED (Green)  
&nbsp;&nbsp;&nbsp;&nbsp;✓ VERIFICATION PASSED  
&nbsp;&nbsp;&nbsp;&nbsp;✓ The folder has NOT been modified  
&nbsp;&nbsp;&nbsp;&nbsp;✓ All files are identical to the original report  

&nbsp;&nbsp;&nbsp;&nbsp;The folder integrity is INTACT.  
This confirms the dataset is authentic and unchanged since recording.  
#### ✗ VERIFICATION FAILED (Red)  
&nbsp;&nbsp;&nbsp;&nbsp;✗ VERIFICATION FAILED  
&nbsp;&nbsp;&nbsp;&nbsp;✗ The folder HAS been modified  
&nbsp;&nbsp;&nbsp;&nbsp;✗ Files have been added, removed, or changed  

&nbsp;&nbsp;&nbsp;&nbsp;The folder has been TAMPERED WITH.  
This indicates the dataset has been altered. The script will list which files were modified, added, or removed.  
### Step 5: Cross-Reference Master Hashes  
For additional verification, compare the Master Hash displayed by the script with the hash shown in the corresponding video demonstration.  


## Video Timestamps  
Each experiment's Master Hash generation was recorded and is visible at the following timestamps:  
### Experiment;	Video Link;  Timestamp;	Master Hash  
**Experiment 1**;	https://www.youtube.com/watch?v=02kK36e7PoQ&list=PLmGv4G1eSSs4VinzjKMMcWHSIB2g0lfqn&index=6;      [1:02:29]; ```A88A65EA81192BD19CC277CA762EF2B99861822149B36BBE4694A5727C11B93D```  
**Experiment 2**;	https://www.youtube.com/watch?v=tdC4SiR1l64&list=PLmGv4G1eSSs4VinzjKMMcWHSIB2g0lfqn&index=5;         [1:57:33];	```89BDCCDFC264C13101E8A06B9B6AA8C87C28288BE5B3B4F638462A53AADCE065```  
**Experiment 3**;	https://www.youtube.com/watch?v=WV8Bd3qZ0tI&list=PLmGv4G1eSSs4VinzjKMMcWHSIB2g0lfqn&index=4;       [1:02:53];	```8ED1FC3E86576A07F3BB594EA486498FF92B5B05EE374DC5AA199C8B9DAB4781```  
**Experiment 4**;	https://www.youtube.com/watch?v=0gafvWi-vvE&list=PLmGv4G1eSSs4VinzjKMMcWHSIB2g0lfqn&index=3;         [1:11:26];	```FF97C5155E357F97F98F7BB42E7211F23599E94B5932ABA6CE05BE0A71E1FDDA```  
**Experiment 5**;	https://www.youtube.com/watch?v=pqkqGCiJAQk&list=PLmGv4G1eSSs4VinzjKMMcWHSIB2g0lfqn&index=2;       [1:20:31];	```6627FD6FEBA68A42A1B54AC154EEF96D32CF71D10F56524E254D27CCC827C4BA```  
**Experiment 6**;	https://www.youtube.com/watch?v=UkGmpkiNW1M&list=PLmGv4G1eSSs4VinzjKMMcWHSIB2g0lfqn&index=1;    [35:19];	```D183C8E23EA9D6B34BCAA65247CBD3333DF69AABD8592C8EB72CCA5FC763D0FE```  


## Random Stimuli Generation & Random Adaptrons Selection Verification  
The **random_stimuli_adaptrons.py** script was used to generate random stimuli and select random adaptrons for all experiments. This script is included in the repository for transparency and reproducibility.

### Verifying Randomness
Reviewers can inspect the Python script to verify that:
1. Stimuli and Adaptrons were generated using standard random number generation methods
2. No predetermined patterns or biases were introduced
3. The generation process was truly random and unbiased

#### Requirements to run the script:  
&nbsp;&nbsp;&nbsp;&nbsp;• Python 3.7 or higher  
&nbsp;&nbsp;&nbsp;&nbsp;• Required libraries: random  

#### To inspect the script:  
View the script  
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;```cat RandomStimuliGenerator.py```  
Or open in your preferred text editor


## Technical Details  
### Hash Algorithm  
&nbsp;&nbsp;&nbsp;&nbsp;• Algorithm: SHA-256  
&nbsp;&nbsp;&nbsp;&nbsp;• Implementation: PowerShell Get-FileHash cmdlet  
&nbsp;&nbsp;&nbsp;&nbsp;• Stability: Files are sorted by path before hashing to ensure consistent results across systems  

### Integrity Report Format
Each integrity report contains:  
&nbsp;&nbsp;&nbsp;&nbsp;• Generation timestamp  
&nbsp;&nbsp;&nbsp;&nbsp;• Individual file hashes (SHA-256)  
&nbsp;&nbsp;&nbsp;&nbsp;• File sizes and modification dates  
&nbsp;&nbsp;&nbsp;&nbsp;• Master Hash (single hash representing entire dataset)  

### Master Hash Calculation
The Master Hash is computed by:  
1. Calculating SHA-256 hash for each file
2. Sorting files alphabetically by path
3. Combining path and hash: "path|hash"
4. Computing SHA-256 of the combined string
This ensures the Master Hash is stable and consistent regardless of how files are copied or moved.


## Troubleshooting  
### PowerShell Execution Policy Error  
**Error**: "cannot be loaded because running scripts is disabled"
#### Solution:
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;```Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force```  
### File Path Too Long Error 
**Error**: "The specified path, file name, or both are too long"  
**Solution**: Extract files closer to the root directory ```(e.g., C:\Verify\)```

### Verification Failed Unexpectedly  
If verification fails but you believe the dataset is correct:  
1. Re-download the dataset from Zenodo
2. Re-extract the .rar file
3. Ensure you're using the correct integrity report for each experiment
4. Check that no files were accidentally modified during extraction


## Citation  
If you use these datasets or verification methods in your research, please cite:  
Muhammad Ali. (2026). Datasets for the Demonstration of Emergent Cognitive Properties in Primite 1.03 Mini [Data set]. JN Research. https://doi.org/10.5281/zenodo.18301132


## Contact
For questions, issues, or additional information:  
&nbsp;&nbsp;&nbsp;&nbsp;• Email: ali@jn-research.com


## License
This repository is licensed under **CC BY-NC-ND 4.0**. See the (LICENSE) file for full terms.  
**Key Points:**
- ✓ Free to share and use for non-commercial purposes
- ✓ Must provide attribution
- ✗ No commercial use
- ✗ No derivative works

**Proprietary Rights:** JN Research FZ-LLC retains all rights to Adaptronics technology. See LICENSE for details.


## Appendix: Why Cryptographic Verification?  
Cryptographic hashing provides mathematical certainty that data has not been altered:  
&nbsp;&nbsp;&nbsp;&nbsp;• **Deterministic**: Same input always produces same hash  
&nbsp;&nbsp;&nbsp;&nbsp;• **Collision-resistant**: Virtually impossible to find two different inputs with same hash  
&nbsp;&nbsp;&nbsp;&nbsp;• **Avalanche effect**: Changing one bit changes ~50% of hash bits  
&nbsp;&nbsp;&nbsp;&nbsp;• **One-way**: Cannot reverse-engineer data from hash  
This makes it ideal for ensuring data integrity in scientific research, where reproducibility and transparency are paramount.


## Version History
&nbsp;&nbsp;&nbsp;&nbsp;• **v1.0.0** (2025-01-XX): Initial release with all 6 experiments


