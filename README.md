<div align="center">

<h1>Code Snippets</h1>

<h3>Cloud Authentication & User Management for iOS</h3>

<p>
A native SwiftUI application demonstrating Firebase authentication,
cloud-based user profiles and reactive session management.
</p>

<p>
<img src="https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white" alt="Swift"/>
<img src="https://img.shields.io/badge/SwiftUI-007AFF?style=for-the-badge&logo=swift&logoColor=white" alt="SwiftUI"/>
<img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" alt="Firebase"/>
<img src="https://img.shields.io/badge/Firestore-FF7139?style=for-the-badge&logo=firebase&logoColor=white" alt="Firestore"/>
</p>

<p>
<img src="https://img.shields.io/badge/iOS-18.0+-000000?style=flat-square&logo=apple" alt="iOS"/>
<img src="https://img.shields.io/badge/Firebase_SDK-12.11.0-FFCA28?style=flat-square" alt="Firebase SDK"/>
<img src="https://img.shields.io/badge/Architecture-MVVM-555555?style=flat-square" alt="MVVM"/>
<img src="https://img.shields.io/badge/Version-1.0-555555?style=flat-square" alt="Version"/>
<img src="https://img.shields.io/badge/Platform-iPhone-000000?style=flat-square" alt="Platform"/>
</p>

<p>
<a href="#overview">Overview</a> •
<a href="#features">Features</a> •
<a href="#architecture">Architecture</a> •
<a href="#firebase-integration">Firebase</a> •
<a href="#getting-started">Getting Started</a>
</p>

</div>

---

## Overview

Code Snippets is an educational native iOS project developed during my mobile application development training at Syntax Institut.

The project focuses on establishing the backend foundation of an authenticated mobile application using Firebase services.

It demonstrates how authentication, cloud-based user profiles, session restoration and reactive SwiftUI interfaces can work together within a centralized user management architecture.

The current implementation represents the authentication and account management stage of a larger code snippet application concept.

<div align="center">

| Swift Files | Lines of Swift | Original Commits | Firebase Products |
|:---:|:---:|:---:|:---:|
| 6 | 672 | 18 | 4 |

<sub>Project statistics before portfolio documentation.</sub>

</div>

---

## Features

<table>
<tr>
<td width="50%" valign="top">

### Email Authentication

- Account registration
- Email and password sign-in
- SecureField password input
- Authentication error feedback
- Firebase-managed credentials

</td>
<td width="50%" valign="top">

### Anonymous Authentication

- Guest account creation
- Firebase-generated user identifiers
- Default guest profile
- Access without email registration

</td>
</tr>
<tr>
<td valign="top">

### Cloud User Profiles

- Firestore document persistence
- User-specific document identifiers
- Codable serialization
- Registration timestamps
- Profile metadata

</td>
<td valign="top">

### Session Management

- Existing session detection
- Authentication state restoration
- Profile retrieval on startup
- Logout functionality
- Reactive root view switching

</td>
</tr>
<tr>
<td valign="top">

### Registration Interface

- Name and email input
- Password input
- Birth date selection
- Gender selection
- Profession selection

</td>
<td valign="top">

### Diagnostics

- Firebase Crashlytics initialization
- Automatic crash collection enabled
- Reduced Firebase console logging
- Authentication and database error handling

</td>
</tr>
</table>

---

## Application Screens

| Screen | Responsibility |
|---|---|
| LoginView | Email authentication, anonymous sign-in and registration navigation |
| RegisterView | Account creation and initial profile information |
| HomeView | Authenticated application entry point and logout |

The interface uses native SwiftUI components, including NavigationStack, TextField, SecureField, DatePicker, Picker and system button styles.

The current application interface is primarily German.

---

## Architecture

The application follows an MVVM-inspired architecture with a centralized observable user management layer.

```mermaid
flowchart TD
    A[Code Snippets App] --> B[UserViewModel]

    A --> C[LoginView]
    A --> D[HomeView]
    C --> E[RegisterView]

    C --> B
    D --> B
    E --> B

    B --> F[Firebase Authentication]
    B --> G[Cloud Firestore]
    B --> H[FireUser Model]

    A --> I[Firebase Core]
    A --> J[Firebase Crashlytics]

    F --> K[Authentication UID]
    K --> G
    G --> H
```

### Architectural Responsibilities

| Layer | Responsibility |
|---|---|
| Application | Firebase initialization and root view selection |
| Presentation | User input, authentication screens and error feedback |
| ViewModel | Authentication operations, profile retrieval and observable state |
| Model | Typed user profile representation |
| Backend | Authentication and cloud document storage |
| Diagnostics | Crash collection and SDK logging configuration |

### Centralized State Management

The application maintains a shared UserViewModel instance:

```swift
@StateObject private var userViewModel = UserViewModel()
```

Child views observe the same instance:

```swift
@ObservedObject var userViewModel: UserViewModel
```

The ViewModel publishes authentication-related state:

```swift
@Published var user: FireUser?
@Published var authErrorMessage: String?
@Published var authUserId: String?
```

The authenticated interface is selected according to the availability of the loaded user profile:

```swift
var isLoggedIn: Bool {
    user != nil
}
```

This allows SwiftUI to react to profile loading and logout operations without manually navigating between authentication and home screens.

---

## Authentication Lifecycle

```mermaid
stateDiagram-v2
    [*] --> SessionCheck

    SessionCheck --> Login: No existing session
    SessionCheck --> ProfileLoading: Existing session

    Login --> Authentication: Email sign-in
    Login --> Authentication: Anonymous sign-in
    Login --> Registration

    Registration --> Authentication: Create account

    Authentication --> Login: Authentication failure
    Authentication --> ProfileLoading: Existing account
    Authentication --> ProfileCreation: New account or guest

    ProfileCreation --> ProfileLoading
    ProfileLoading --> Home: Profile loaded
    ProfileLoading --> ProfileUnavailable: Profile missing or load failed

    Home --> Login: Logout
```

### Authentication Methods

| Method | Firebase Operation | Profile Operation |
|---|---|---|
| Email registration | createUser | Create and retrieve profile |
| Email login | signIn | Retrieve existing profile |
| Anonymous login | signInAnonymously | Create and retrieve guest profile |
| Session restoration | currentUser | Retrieve existing profile |
| Logout | signOut | Clear local authentication state |

---

## Firebase Integration

The project integrates four Firebase SDK products through Swift Package Manager.

<table>
<tr>
<th>Product</th>
<th>Purpose</th>
</tr>
<tr>
<td><strong>FirebaseCore</strong></td>
<td>Application initialization and Firebase configuration</td>
</tr>
<tr>
<td><strong>FirebaseAuth</strong></td>
<td>Email/password authentication, anonymous accounts and session management</td>
</tr>
<tr>
<td><strong>FirebaseFirestore</strong></td>
<td>Cloud-based user document storage and retrieval</td>
</tr>
<tr>
<td><strong>FirebaseCrashlytics</strong></td>
<td>Crash reporting integration and collection configuration</td>
</tr>
</table>

### Application Initialization

Firebase is configured during application initialization:

```swift
init() {
    FirebaseConfiguration.shared.setLoggerLevel(.min)

    FirebaseApp.configure()

    Crashlytics.crashlytics()
        .setCrashlyticsCollectionEnabled(true)
}
```

The application subsequently checks for an existing authentication session when its root interface appears.

---

## Cloud Data Model

User profiles are represented by a strongly typed Swift structure:

```swift
struct FireUser: Codable, Identifiable {
    let id: String
    let registeredOn: Date
    let name: String
    let birthDate: Date
    let gender: String
    let job: String
}
```

### Firestore Document Structure

```text
Cloud Firestore
└── users
    └── {firebase-auth-uid}
        ├── id
        ├── registeredOn
        ├── name
        ├── birthDate
        ├── gender
        └── job
```

| Field | Swift Type | Purpose |
|---|---|---|
| id | String | Firebase Authentication UID |
| registeredOn | Date | Account registration timestamp |
| name | String | Display name |
| birthDate | Date | User-provided birth date |
| gender | String | Selected profile value |
| job | String | Selected profession |

Firebase Authentication manages account credentials separately from the Firestore profile.

Passwords are not included in the FireUser model or written into the profile document by the application.

### Authentication and Profile Relationship

```mermaid
erDiagram
    AUTH_USER ||--o| FIRESTORE_PROFILE : identifies

    AUTH_USER {
        string uid PK
        string email
        string provider
    }

    FIRESTORE_PROFILE {
        string id PK
        timestamp registeredOn
        string name
        timestamp birthDate
        string gender
        string job
    }
```

The Firebase Authentication UID is reused as the Firestore document identifier, connecting authenticated accounts to their corresponding profile data.

---

## Registration Workflow

```mermaid
sequenceDiagram
    actor User
    participant UI as RegisterView
    participant VM as UserViewModel
    participant Auth as Firebase Auth
    participant DB as Cloud Firestore

    User->>UI: Enter account and profile information
    UI->>VM: registerWithEmail
    VM->>Auth: Create account
    Auth-->>VM: Authentication UID
    VM->>DB: Submit profile document
    VM->>DB: Request profile document
    DB-->>VM: Profile data
    VM->>VM: Decode FireUser
    VM-->>UI: Publish user state
    Note over UI,VM: Root interface switches to HomeView
```

The current implementation submits the Firestore write and then requests the profile without explicitly awaiting server-side write confirmation.

---

## Firestore Operations

### Creating a Profile

The ViewModel constructs a FireUser instance and encodes it directly into a Firestore document:

```swift
try db.collection("users")
    .document(id)
    .setData(from: fireUser)
```

### Retrieving a Profile

Firestore documents are decoded into the application's typed model:

```swift
let fireUser = try snapshot?.data(as: FireUser.self)
self?.user = fireUser
```

### Restoring a Session

```swift
guard FirebaseApp.app() != nil else { return }

guard let currentUser = Auth.auth().currentUser else {
    return
}

authUserId = currentUser.uid
fetchUser(id: currentUser.uid)
```

### Logout

```swift
try Auth.auth().signOut()

user = nil
authUserId = nil
```

These operations demonstrate the relationship between cloud authentication, document persistence and local observable application state.

---

## Error Handling

The application handles errors returned by Firebase Authentication and Firestore.

Authentication and profile retrieval errors are exposed through:

```swift
@Published var authErrorMessage: String?
```

The login and registration screens observe this property and display the corresponding message.

The implementation also demonstrates:

- Swift do-catch error handling
- Optional binding and guard statements
- Weak self capture in asynchronous callbacks
- Codable decoding error handling
- Console diagnostics for selected operations

---

## Technology Stack

| Technology | Application |
|---|---|
| Swift | Native application development |
| SwiftUI | Declarative user interfaces |
| Foundation | Core types and serialization |
| Firebase Authentication | Cloud account management |
| Cloud Firestore | Document-oriented persistence |
| Firebase Core | SDK initialization |
| Firebase Crashlytics | Crash reporting integration |
| Codable | User profile serialization |
| ObservableObject | Observable application state |
| Swift Package Manager | Dependency management |
| Xcode | Development and build environment |

### Build Configuration

| Configuration | Value |
|---|---|
| Minimum iOS version | 18.0 |
| Target device | iPhone |
| Swift language mode | 5 |
| Firebase SDK | 12.11.0 |
| Application version | 1.0 |

---

## Project Structure

```text
Code-Snippets/
│
├── Code Snippets.xcodeproj/
│   └── project.xcworkspace/
│       └── xcshareddata/
│           └── swiftpm/
│               └── Package.resolved
│
├── Code Snippets/
│   ├── Code_SnippetsApp.swift
│   ├── FireUser.swift
│   │
│   ├── ViewModels/
│   │   └── UserViewModel.swift
│   │
│   ├── Views/
│   │   ├── LoginView.swift
│   │   ├── RegisterView.swift
│   │   └── HomeView.swift
│   │
│   ├── Assets.xcassets/
│   └── Preview Content/
│
├── .gitignore
└── README.md
```

A Firebase configuration file named GoogleService-Info.plist is required in the application target when running the project.

---

## Development Milestones

| Stage | Implementation |
|---|---|
| 01 | Native SwiftUI project initialization |
| 02 | Firebase SDK integration |
| 03 | Anonymous authentication |
| 04 | Login and registration interfaces |
| 05 | Session restoration and logout |
| 06 | Authentication error feedback |
| 07 | Firestore user model and persistence |
| 08 | Extended registration profile |
| 09 | Crashlytics configuration |
| 10 | Source code documentation |

The original Git history documents the incremental development of the application.

---

## Getting Started

### Requirements

- macOS with a compatible Xcode installation
- iOS 18.0 or later
- An iPhone simulator or physical device
- A Firebase project
- Internet connectivity
- An Xcode version compatible with Firebase SDK 12.11.0

### 1. Clone the Repository

```bash
git clone https://github.com/arj4ng/Code-Snippets.git
cd Code-Snippets
```

### 2. Open the Project

```bash
open "Code Snippets.xcodeproj"
```

Xcode resolves the Firebase dependencies through Swift Package Manager.

### 3. Configure Firebase

Use your own Firebase development project.

1. Register an iOS application using the Xcode target's bundle identifier.
2. Download its GoogleService-Info.plist configuration file.
3. Add the configuration file to the application target.
4. Enable Email/Password authentication.
5. Enable Anonymous authentication.
6. Create a Cloud Firestore database.
7. Configure appropriate Firestore security rules.
8. Select an iPhone simulator and run the application.

### 4. Configure Firestore Access

The following is an illustrative starting point for restricting profile access to the authenticated owner.

```javascript
rules_version = '2';

service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, create, update: if request.auth != null
        && request.auth.uid == userId;
    }
  }
}
```

These example rules are not a verified deployment configuration or a complete production security policy. Additional field validation and application-specific authorization should be implemented before production use.

---

## Security & Privacy Considerations

The application is an educational prototype and should be connected to an isolated Firebase development project.

Important considerations include:

- Firebase Authentication handles account credentials.
- Firestore access must be restricted using server-side security rules.
- Firebase client configuration does not replace authorization.
- Service account credentials must never be embedded in the application.
- User profile data should be limited to necessary information.
- Crash reporting requires appropriate privacy disclosures.
- Authentication and profile creation should be treated as separate operations with independent failure handling.

Use fictional profile information when evaluating the application.

---

## Manual Verification

After configuring Firebase, the following scenarios can be used to evaluate the implementation:

| Scenario | Expected Behavior |
|---|---|
| Register a new account | Firebase account and profile are created |
| Sign in with an existing account | Existing profile is retrieved |
| Enter invalid credentials | Authentication error is displayed |
| Sign in anonymously | Guest account and default profile are created |
| Restart the application | Existing session and profile are retrieved |
| Log out | Local user state is cleared and login screen appears |
| Deny Firestore profile access | Profile retrieval fails and error state is updated |

These are suggested manual verification scenarios rather than recorded automated test results.

---

## Future Improvements

| Area | Potential Improvement |
|---|---|
| Authentication | Email verification and password reset |
| Session management | Firebase authentication state listener |
| Architecture | Separate authentication and profile repositories |
| Concurrency | MainActor isolation and async/await migration |
| Reliability | Await confirmed profile writes and handle partial registration failures |
| Interface | Loading indicators and disabled submission states |
| Validation | Email, password and profile input validation |
| Security | Field-level Firestore rules and authorization testing |
| Privacy | Data minimization and account deletion |
| Diagnostics | Verify Crashlytics reporting and symbol upload configuration |
| Testing | Mock services and Firebase Emulator integration |
| Application features | Code snippet creation, editing, search and organization |

---

## Project Scope

This repository represents a learning project focused on integrating a cloud backend into a native iOS application.

The implemented scope includes authentication, account registration, anonymous access, profile persistence, session restoration and crash reporting configuration.

Code snippet creation, editing, synchronization and organization are not implemented in the current version.

---

## Related Portfolio Projects

| Project | Focus |
|---|---|
| [SwiftUI Resume](https://github.com/arj4ng/SwiftUI-Resume) | Modular SwiftUI interfaces and visual design |
| [SmartHome](https://github.com/arj4ng/SmartHome) | Reactive device state and custom visualization |
| [FoodTracker](https://github.com/arj4ng/FoodTracker) | State management and data visualization |
| [DreamJobs](https://github.com/arj4ng/DreamJobs) | SwiftData and relational data modeling |
| [CashFlow](https://github.com/arj4ng/CashFlow) | Collaborative development and persistent financial data |
| [Quotely](https://github.com/arj4ng/Quotely) | REST APIs, asynchronous networking and masonry layouts |
| [Code Snippets](https://github.com/arj4ng/Code-Snippets) | Cloud authentication and user management |

---

<div align="center">

### Developed by Arjang Khademi

Mobile Application Development · Software Engineering · UI/UX

<a href="https://github.com/arj4ng">
<img src="https://img.shields.io/badge/GitHub-arj4ng-181717?style=for-the-badge&logo=github" alt="GitHub"/>
</a>

<a href="https://www.linkedin.com/in/arjangkhdm/">
<img src="https://img.shields.io/badge/LinkedIn-Arjang_Khademi-0A66C2?style=for-the-badge&logo=linkedin" alt="LinkedIn"/>
</a>

<br><br>

<sub>Developed during mobile application development training at Syntax Institut, March 2026.</sub>

</div>
