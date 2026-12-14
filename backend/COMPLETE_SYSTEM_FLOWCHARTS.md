# Complete System Flowcharts
## School Attendance Monitoring System with RFID

---

## FLOWCHART 1: System Overview (High-Level)

**Purpose:** Shows all user types and main system processes

### Shapes to Use:
- **Oval** = Start/End
- **Rectangle** = Process
- **Diamond** = Decision
- **Parallelogram** = Input/Output

### Flowchart Structure:

```
┌─────────────────────────────────────────────────────────────────┐
│                    [START - System Access]                       │
└───────────────────────────┬─────────────────────────────────────┘
                            │
                            ▼
                ┌───────────────────────┐
                │   Landing Page        │
                │ (Choose User Type)    │
                └───────────┬───────────┘
                            │
            ┌───────────────┼───────────────┐
            │               │               │
            ▼               ▼               ▼
    ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
    │ Admin Login  │ │Parent Login/ │ │RFID Scanner  │
    │              │ │  Register    │ │   Device     │
    └──────┬───────┘ └──────┬───────┘ └──────┬───────┘
           │                │                │
           ▼                ▼                ▼
    ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
    │   Admin      │ │   Parent     │ │  Attendance  │
    │  Dashboard   │ │  Dashboard   │ │   Logging    │
    └──────┬───────┘ └──────┬───────┘ └──────┬───────┘
           │                │                │
    ┌──────┴────┐    ┌──────┴────┐   ┌──────┴────┐
    │           │    │           │   │           │
    ▼           ▼    ▼           ▼   ▼           ▼
┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐
│Student │ │Reports │ │View    │ │Receive │ │Record  │ │Send    │
│Mgmt    │ │& Stats │ │Children│ │Alerts  │ │IN/OUT  │ │Email   │
└────────┘ └────────┘ └────────┘ └────────┘ └────────┘ └────────┘
     │          │          │          │          │          │
     └──────────┴──────────┴──────────┴──────────┴──────────┘
                            │
                            ▼
                        [END]
```

**Key Components:**
1. Three entry points: Admin, Parent, RFID Scanner
2. Each has dedicated dashboard/interface
3. All processes feed into central database
4. Automated email notifications
5. Real-time updates across all interfaces

---

## FLOWCHART 2: Admin - Add Student Process

### Step-by-Step Flow:

```
[START: Admin Dashboard]
         │
         ▼
[Click "Add Student" Button]
         │
         ▼
┌──────────────────────────────┐
│  Display Student Form        │
│  ────────────────────        │
│  • RFID Tag UID (required)   │
│  • School ID (auto or manual)│
│  • First Name (required)     │
│  • Last Name (required)      │
│  • Middle Name (optional)    │
│  • Email (optional)          │
│  • Education Level (dropdown)│
│  • Grade (dropdown)          │
│  • Section (text)            │
│  • Course (if College)       │
│  • Parent Name (required)    │
│  • Parent Email (required)   │
│  • Parent Phone (required)   │
│  • Upload Photo (optional)   │
│  • Signature (optional)      │
└──────────────┬───────────────┘
               │
               ▼
       ┌───────────────┐
       │ Admin clicks  │
       │ "Save" button │
       └───────┬───────┘
               │
               ▼
       ╔═══════════════╗
       ║  VALIDATION   ║
       ║   CHECKS      ║
       ╚═══════════════╝
               │
        ┌──────┴──────┐
        │             │
        ▼             ▼
      [No]         [Yes]
        │             │
        ▼             ▼
┌──────────────┐  ┌──────────────────┐
│Display Error:│  │Save to Database: │
│• Missing     │  │• students table  │
│  required    │  │• Set archived=   │
│  fields      │  │  false           │
│• Invalid     │  │• Set status=     │
│  email       │  │  Active          │
│• Duplicate   │  │• Generate school │
│  RFID tag    │  │  ID if empty     │
│• Duplicate   │  │                  │
│  school ID   │  │                  │
└──────┬───────┘  └────────┬─────────┘
       │                   │
       │                   ▼
       │          ┌──────────────────┐
       │          │Upload Photo to   │
       │          │Cloudinary (if    │
       │          │provided)         │
       │          └────────┬─────────┘
       │                   │
       │                   ▼
       │          ┌──────────────────┐
       │          │Send Welcome Email│
       │          │to Parent:        │
       │          │• Student Name    │
       │          │• RFID Tag ID     │
       │          │• Registration    │
       │          │  Link (pre-      │
       │          │  filled)         │
       │          └────────┬─────────┘
       │                   │
       │                   ▼
       │          ┌──────────────────┐
       │          │Show Success      │
       │          │Message:          │
       │          │"Student added    │
       │          │successfully!"    │
       │          └────────┬─────────┘
       │                   │
       └───────────────────┤
                           ▼
                ┌──────────────────┐
                │Refresh Student   │
                │List (shows new   │
                │student)          │
                └────────┬─────────┘
                         │
                         ▼
                     [END]
```

**Key Decision Points:**
- Required field validation
- Email format validation
- Duplicate RFID tag check
- Duplicate school ID check
- Photo upload success/failure

**Error Messages:**
- "RFID tag UID already in use"
- "School ID already in use"
- "Missing required fields: [field names]"
- "Invalid email format"

---

## FLOWCHART 3: Parent Registration Process

### Step-by-Step Flow:

```
[START: Parent Receives Welcome Email]
         │
         ▼
┌──────────────────────┐
│ Email Content:       │
│ • "Your child [name] │
│   has been enrolled" │
│ • RFID Tag: XXXXX    │
│ • Registration Link  │
│   (click here)       │
└──────────┬───────────┘
           │
           ▼
[Parent Clicks Registration Link]
           │
           ▼
┌──────────────────────────────┐
│ Registration Page Loaded     │
│ ───────────────────────      │
│ PRE-FILLED:                  │
│ • Email (from URL param)     │
│ • RFID Tag (from URL param)  │
│                              │
│ PARENT FILLS:                │
│ • Password                   │
│ • Confirm Password           │
│ • (Can add more children's   │
│   RFID tags if needed)       │
└──────────────┬───────────────┘
               │
               ▼
       [Parent Clicks "Register"]
               │
               ▼
       ╔═══════════════╗
       ║  VALIDATION   ║
       ╚═══════════════╝
               │
        ┌──────┴──────┐
        │             │
        ▼             ▼
      [No]         [Yes]
        │             │
        ▼             ▼
┌──────────────┐  ┌──────────────────┐
│Display Error:│  │Create Account:   │
│• Passwords   │  │1. Hash password  │
│  don't match │  │2. Save to parents│
│• Weak        │  │   table          │
│  password    │  │3. email_verified │
│• Email       │  │   = false        │
│  already     │  │4. Create records │
│  exists      │  │   in parent_     │
│• Invalid     │  │   students table │
│  RFID tag    │  │                  │
└──────┬───────┘  └────────┬─────────┘
       │                   │
       │                   ▼
       │          ┌──────────────────┐
       │          │Generate 6-Digit  │
       │          │Verification Code │
       │          │(random)          │
       │          └────────┬─────────┘
       │                   │
       │                   ▼
       │          ┌──────────────────┐
       │          │Save Code:        │
       │          │• verification_   │
       │          │  code            │
       │          │• verification_   │
       │          │  code_expires    │
       │          │  (15 min)        │
       │          └────────┬─────────┘
       │                   │
       │                   ▼
       │          ┌──────────────────┐
       │          │Send Verification │
       │          │Email:            │
       │          │"Your code: 123456│
       │          │ Expires in 15 min│
       │          └────────┬─────────┘
       │                   │
       │                   ▼
       │          ┌──────────────────┐
       │          │Redirect to       │
       │          │Email Verification│
       │          │Page              │
       │          └────────┬─────────┘
       │                   │
       └───────────────────┤
                           ▼
                ┌──────────────────┐
                │Show 6-Digit Code │
                │Input Fields      │
                └────────┬─────────┘
                         │
                         ▼
             [Parent Enters 6 Digits]
                         │
                         ▼
                 ╔═══════════════╗
                 ║ Code Valid?   ║
                 ╚═══════════════╝
                         │
                  ┌──────┴──────┐
                  │             │
                  ▼             ▼
              [No/Expired]    [Yes]
                  │             │
                  ▼             ▼
          ┌──────────────┐  ┌──────────────┐
          │Show Error:   │  │Update:       │
          │"Invalid or   │  │email_verified│
          │expired code" │  │= true        │
          │              │  │              │
          │[Resend Code] │  │              │
          │button        │  │              │
          └──────┬───────┘  └──────┬───────┘
                 │                 │
                 │                 ▼
                 │        ┌──────────────┐
                 │        │Show Success: │
                 │        │"Email        │
                 │        │ verified!"   │
                 │        └──────┬───────┘
                 │               │
                 │               ▼
                 │        ┌──────────────┐
                 │        │Auto-redirect │
                 │        │to Login Page │
                 │        │(3 seconds)   │
                 │        └──────┬───────┘
                 │               │
                 └───────────────┘
                                 │
                                 ▼
                             [END]
```

**Key Decision Points:**
- Password validation (min 6 characters)
- Email already registered check
- RFID tag exists in students table
- Verification code valid & not expired

**Email Templates:**
1. **Welcome Email** (Blue theme)
2. **Verification Code Email** (Blue theme, 15-min expiry)

---

## FLOWCHART 4: Parent Login & Dashboard

### Step-by-Step Flow:

```
[START: Parent Portal Login Page]
         │
         ▼
┌──────────────────────┐
│ Login Form:          │
│ • Email              │
│ • Password           │
│ • [Login] button     │
│ • [Forgot Password?] │
└──────────┬───────────┘
           │
           ▼
[Parent Enters Credentials & Clicks Login]
           │
           ▼
   ╔═══════════════╗
   ║ Validate      ║
   ║ Credentials   ║
   ╚═══════════════╝
           │
    ┌──────┴──────┐
    │             │
    ▼             ▼
  [Invalid]    [Valid]
    │             │
    ▼             ▼
┌──────────┐  ╔═══════════════╗
│Show      │  ║ Email         ║
│Error:    │  ║ Verified?     ║
│"Invalid  │  ╚═══════════════╝
│email or  │         │
│password" │   ┌─────┴─────┐
└────┬─────┘   │           │
     │         ▼           ▼
     │       [No]        [Yes]
     │        │           │
     │        ▼           ▼
     │  ┌──────────┐  ┌──────────────┐
     │  │Redirect  │  │Generate JWT  │
     │  │to Verify │  │Token         │
     │  │Email Page│  └──────┬───────┘
     │  └────┬─────┘         │
     │       │               ▼
     │       │      ┌──────────────┐
     │       │      │Store Token in│
     │       │      │localStorage  │
     │       │      └──────┬───────┘
     │       │             │
     │       │             ▼
     │       │      ┌──────────────┐
     │       │      │Fetch Parent  │
     │       │      │Data from API │
     │       │      └──────┬───────┘
     │       │             │
     └───────┴─────────────┤
                           ▼
                    ╔══════════════╗
                    ║ Has Multiple ║
                    ║  Children?   ║
                    ╚══════════════╝
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
                  [No]          [Yes]
                    │             │
                    ▼             ▼
          ┌──────────────┐  ┌──────────────┐
          │Load Single   │  │Show Dropdown │
          │Child Data    │  │to Select     │
          │              │  │Child         │
          └──────┬───────┘  └──────┬───────┘
                 │                 │
                 │                 ▼
                 │      [Parent Selects Child]
                 │                 │
                 └─────────────────┤
                                   ▼
                        ┌──────────────────┐
                        │ Display Dashboard│
                        │ ────────────────│
                        │ HEADER:          │
                        │ • BC Logo        │
                        │ • "Welcome, Mom!"│
                        │ • Child Dropdown │
                        │ • Logout Button  │
                        │                  │
                        │ PROFILE CARD:    │
                        │ • Child Photo    │
                        │ • Name, Grade    │
                        │ • School ID      │
                        │ • Status Badge   │
                        │                  │
                        │ RECENT ACTIVITY: │
                        │ • Last 10 scans  │
                        │ • IN/OUT status  │
                        │ • Time stamps    │
                        │                  │
                        │ STATISTICS:      │
                        │ • Today's Status │
                        │ • This Week      │
                        │ • This Month     │
                        └────────┬─────────┘
                                 │
                                 ▼
                          ╔══════════════╗
                          ║ User Action? ║
                          ╚══════════════╝
                                 │
                    ┌────────────┼────────────┐
                    │            │            │
                    ▼            ▼            ▼
            [Switch Child] [View More]  [Logout]
                    │            │            │
                    │            │            ▼
                    │            │     ┌──────────┐
                    │            │     │Clear JWT │
                    │            │     │Token     │
                    │            │     └────┬─────┘
                    │            │          │
                    │            │          ▼
                    │            │     [Redirect
                    │            │      to Login]
                    │            │          │
                    └────────────┴──────────┘
                                            │
                                            ▼
                                        [END]
```

**Dashboard Features:**
1. **Profile Section:**
   - Child photo
   - Full name (Last, First M.)
   - School ID
   - Grade, Section/Course
   - Status: Active/Inactive

2. **Recent Activity:**
   - Last 10 scans
   - IN/OUT status
   - Date & time
   - Color-coded (green IN, red OUT)

3. **Statistics:**
   - Today: Present/Absent
   - This Week: X days present
   - This Month: X days present

4. **Actions:**
   - Switch child (if multiple)
   - View detailed history
   - Logout

---

## FLOWCHART 5: RFID Attendance Scanning

*(This is your existing flowchart - keep it as is!)*

### Additional Details to Add:

**After "System verifies RFID ID in database":**

Add this check:

```
[System verifies RFID ID]
         │
         ▼
 ╔════════════════╗
 ║ Student Found? ║
 ╚════════════════╝
         │
   ┌─────┴─────┐
   │           │
   ▼           ▼
 [No]        [Yes]
   │           │
   │           ▼
   │   ╔════════════════╗
   │   ║ Student Active?║
   │   ║ (not archived) ║
   │   ╚════════════════╝
   │           │
   │     ┌─────┴─────┐
   │     │           │
   │     ▼           ▼
   │   [No]        [Yes]
   │     │           │
   │     ▼           ▼
   │ [Error:    [Continue to
   │  Card       determine
   │  archived   IN/OUT]
   │  or         │
   │  inactive]  │
   │     │       │
   └─────┴───────┘
         │
         ▼
   [Display Error
    & Log Attempt]
         │
         ▼
      [END]
```

**Error Messages:**
- "Student not found for RFID tag: [TAG_ID]"
- "This student card has been archived and is no longer active. Please contact the admin office."
- "This student card is inactive. Please contact the admin office."

---

## FLOWCHART 6: Admin - Archive Student

### Step-by-Step Flow:

```
[START: Admin Views Student Profile]
         │
         ▼
[Admin Clicks "Archive" Button]
         │
         ▼
┌──────────────────────────────┐
│ Show Confirmation Dialog:    │
│ ────────────────────────    │
│ 📦 Archive Student?          │
│                              │
│ "Are you sure you want to    │
│  archive [Student Name]?     │
│  You can restore them later  │
│  from the Archived section." │
│                              │
│  [Cancel]  [Yes, Archive]    │
└──────────────┬───────────────┘
               │
               ▼
       ╔═══════════════╗
       ║ User Confirms?║
       ╚═══════════════╝
               │
        ┌──────┴──────┐
        │             │
        ▼             ▼
    [Cancel]      [Confirm]
        │             │
        ▼             ▼
  [Close Dialog] ┌──────────────┐
        │        │Update Student│
        │        │in Database:  │
        │        │• archived=   │
        │        │  true        │
        │        │• status=     │
        │        │  'Inactive'  │
        │        └──────┬───────┘
        │               │
        │               ▼
        │        ┌──────────────┐
        │        │Student       │
        │        │Disappears    │
        │        │from Main List│
        │        └──────┬───────┘
        │               │
        │               ▼
        │        ┌──────────────┐
        │        │RFID Card     │
        │        │Blocked:      │
        │        │Cannot scan   │
        │        │anymore       │
        │        └──────┬───────┘
        │               │
        │               ▼
        │        ┌──────────────┐
        │        │Show Success  │
        │        │Toast:        │
        │        │"Student      │
        │        │ archived"    │
        │        └──────┬───────┘
        │               │
        └───────────────┤
                        ▼
                 [Return to
                  Student List]
                        │
                        ▼
                    [END]
```

**What Happens After Archive:**

```
[Student Archived]
         │
    ┌────┴────┐
    │         │
    ▼         ▼
[RFID Scan] [Parent View]
  Attempt     Dashboard
    │           │
    ▼           ▼
[Error:     [Still Shows
 Card        Child with
 archived]   "Inactive"
             Status]
```

**To Restore:**

```
[Admin Goes to "Archived Students" Section]
         │
         ▼
[Finds Archived Student]
         │
         ▼
[Clicks "Restore" Button]
         │
         ▼
[Update Database:
 • archived = false
 • status = 'Active']
         │
         ▼
[Student Returns to Main List]
         │
         ▼
[RFID Card Works Again]
         │
         ▼
     [END]
```

---

## FLOWCHART 7: Forgot Password Process

### Step-by-Step Flow:

```
[START: Parent on Login Page]
         │
         ▼
[Clicks "Forgot Password?" Link]
         │
         ▼
┌──────────────────────┐
│ Forgot Password Page │
│ ──────────────────── │
│ "Enter your email    │
│  to reset password"  │
│                      │
│  [Email Input]       │
│  [Send Code] button  │
└──────────┬───────────┘
           │
           ▼
[Parent Enters Email & Clicks Send]
           │
           ▼
   ╔═══════════════╗
   ║ Email Exists? ║
   ╚═══════════════╝
           │
    ┌──────┴──────┐
    │             │
    ▼             ▼
  [No]          [Yes]
    │             │
    ▼             ▼
┌──────────┐  ┌──────────────┐
│Show      │  │Generate      │
│Error:    │  │6-Digit Reset │
│"Email not│  │Code (random) │
│found"    │  └──────┬───────┘
└────┬─────┘         │
     │               ▼
     │      ┌──────────────┐
     │      │Save to       │
     │      │Database:     │
     │      │• reset_      │
     │      │  password_   │
     │      │  code        │
     │      │• reset_      │
     │      │  password_   │
     │      │  code_expires│
     │      │  (15 min)    │
     │      └──────┬───────┘
     │             │
     │             ▼
     │      ┌──────────────┐
     │      │Send Reset    │
     │      │Email (RED):  │
     │      │"Your reset   │
     │      │ code: 123456"│
     │      │"Expires in   │
     │      │ 15 minutes"  │
     │      └──────┬───────┘
     │             │
     │             ▼
     │      ┌──────────────┐
     │      │Show Code     │
     │      │Input Page    │
     │      └──────┬───────┘
     │             │
     └─────────────┤
                   ▼
        [Parent Enters 6-Digit Code]
                   │
                   ▼
           ╔═══════════════╗
           ║ Code Valid &  ║
           ║ Not Expired?  ║
           ╚═══════════════╝
                   │
            ┌──────┴──────┐
            │             │
            ▼             ▼
       [No/Expired]     [Yes]
            │             │
            ▼             ▼
    ┌──────────────┐  ┌──────────────┐
    │Show Error:   │  │Show Password │
    │"Invalid or   │  │Reset Form:   │
    │ expired code"│  │• New Password│
    │              │  │• Confirm     │
    │[Resend Code] │  │  Password    │
    │button        │  │[Reset] button│
    └──────┬───────┘  └──────┬───────┘
           │                 │
           │                 ▼
           │      [Parent Enters New Password]
           │                 │
           │                 ▼
           │         ╔═══════════════╗
           │         ║  Passwords    ║
           │         ║    Match?     ║
           │         ╚═══════════════╝
           │                 │
           │          ┌──────┴──────┐
           │          │             │
           │          ▼             ▼
           │        [No]          [Yes]
           │          │             │
           │          ▼             ▼
           │  ┌──────────────┐  ┌──────────────┐
           │  │Show Error:   │  │Hash New      │
           │  │"Passwords    │  │Password      │
           │  │ don't match" │  └──────┬───────┘
           │  └──────┬───────┘         │
           │         │                 ▼
           │         │         ┌──────────────┐
           │         │         │Update in     │
           │         │         │Database:     │
           │         │         │• password_   │
           │         │         │  hash        │
           │         │         │• Clear reset │
           │         │         │  code fields │
           │         │         └──────┬───────┘
           │         │                │
           │         │                ▼
           │         │        ┌──────────────┐
           │         │        │Show Success: │
           │         │        │"Password     │
           │         │        │ reset!"      │
           │         │        └──────┬───────┘
           │         │               │
           │         │               ▼
           │         │        ┌──────────────┐
           │         │        │Auto-redirect │
           │         │        │to Login Page │
           │         │        │(3 seconds)   │
           │         │        └──────┬───────┘
           │         │               │
           └─────────┴───────────────┘
                                     │
                                     ▼
                                 [END]
```

**Email Template (Red Theme):**
```
Subject: Password Reset Code - Benedicto College

Hello [Parent Name],

We received a request to reset your password.

Your reset code is: 123456

This code will expire in 15 minutes.

If you didn't request this, please ignore this email.

Best regards,
Benedicto College RFID System
```

---

## FLOWCHART 8: System Integration Flow

**Shows how all processes connect:**

```
┌─────────────────────────────────────────────────────────────┐
│                    COMPLETE SYSTEM FLOW                      │
└─────────────────────────────────────────────────────────────┘

[1. Admin Adds Student]
         │
         ├─→ Save to students table
         ├─→ Upload photo to Cloudinary
         └─→ Trigger: Send Welcome Email
                      │
                      ▼
         [2. Parent Receives Email]
                      │
                      ├─→ Student name
                      ├─→ RFID tag ID
                      └─→ Registration link (pre-filled)
                              │
                              ▼
              [3. Parent Clicks Link & Registers]
                              │
                              ├─→ Create parents table record
                              ├─→ Hash password
                              ├─→ Create parent_students junction
                              └─→ Trigger: Send Verification Email
                                          │
                                          ▼
                          [4. Parent Verifies Email]
                                          │
                                          ├─→ Enter 6-digit code
                                          ├─→ Mark email_verified = true
                                          └─→ Can now login
                                                      │
                                                      ▼
                                      [5. Parent Logs In]
                                                      │
                                                      ├─→ JWT token generated
                                                      ├─→ Fetch children data
                                                      └─→ Show dashboard
                                                                  │
                    ┌─────────────────────────────────────────────┤
                    │                                             │
                    ▼                                             ▼
        [6. Student Scans RFID]              [7. Parent Views Dashboard]
                    │                                             │
                    ├─→ Verify card active                       ├─→ See profile
                    ├─→ Determine IN/OUT                          ├─→ Recent activity
                    ├─→ Save to attendancelogs                    └─→ Statistics
                    ├─→ Update dashboard (real-time)
                    └─→ Trigger: Send Email to Parent
                                  │
                                  ▼
                  [8. Parent Receives Notification]
                                  │
                                  ├─→ "Your student entered at 07:30 AM"
                                  ├─→ "Your student exited at 05:15 PM"
                                  └─→ Check dashboard for details
                                              │
                                              ▼
                                  [9. Admin Views Reports]
                                              │
                                              ├─→ Today's statistics
                                              ├─→ Student-wise report
                                              ├─→ Monthly summary
                                              └─→ Export to CSV/PDF

                                              │
                                              ▼
                                      [CONTINUOUS CYCLE]
```

---

## Color Coding Recommendation:

Use these colors in your flowcharts:

- **Admin processes**: Blue (#3B82F6)
- **Parent processes**: Green (#10B981)
- **RFID/System processes**: Purple (#8B5CF6)
- **Email/Notifications**: Orange (#F59E0B)
- **Errors**: Red (#EF4444)
- **Success**: Green (#22C55E)
- **Decisions**: Yellow (#FCD34D)

---

## Tools to Create Flowcharts:

1. **draw.io** (Free)
   - Website: https://app.diagrams.net/
   - Best for detailed technical flowcharts
   - Export as PNG, PDF, SVG

2. **Lucidchart** (Free tier available)
   - Website: https://www.lucidchart.com/
   - Professional templates
   - Collaboration features

3. **Microsoft PowerPoint**
   - Use SmartArt or Shapes
   - Good for presentations
   - Easy to learn

4. **Microsoft Visio** (If available)
   - Professional flowchart tool
   - Many templates

5. **Figma** (Free)
   - Modern design tool
   - Great for presentations

---

## Tips for Creating Your Flowcharts:

1. **Use Standard Shapes:**
   - Oval/Rounded rectangle: Start/End
   - Rectangle: Process/Action
   - Diamond: Decision
   - Parallelogram: Input/Output
   - Cylinder: Database

2. **Keep It Clear:**
   - Use arrows to show flow direction
   - Label all decision branches (Yes/No)
   - Use consistent spacing
   - Align shapes properly

3. **Add Details:**
   - Field names in forms
   - Error messages
   - Success messages
   - Time constraints (e.g., "15 minutes")

4. **Use Swimlanes** (for Flowchart 8):
   - Admin lane
   - Parent lane
   - System lane
   - Database lane

5. **Color Code:**
   - Different colors for different user types
   - Consistent colors across all flowcharts

---

## Presentation Order:

1. **Start with Flowchart 8** (System Overview)
   - Shows big picture
   - Explains how everything connects

2. **Then show individual flowcharts:**
   - Flowchart 2: Admin adds student
   - Flowchart 3: Parent registration
   - Flowchart 4: Parent dashboard
   - Flowchart 5: RFID scanning
   - Flowchart 6: Archive student
   - Flowchart 7: Forgot password

3. **End with Flowchart 1** (High-level overview)
   - Tie everything together
   - Show complete system

---

## Next Steps:

1. Choose a tool (I recommend draw.io - it's free and powerful)
2. Start with Flowchart 1 (simplest)
3. Move to detailed flowcharts (2-7)
4. Create integration flow (Flowchart 8)
5. Export as PNG/PDF
6. Add to your presentation

Need help with a specific flowchart? Let me know!
