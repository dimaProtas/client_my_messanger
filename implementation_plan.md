# Implementation Plan: Messenger Android Client (Flutter)

## 1. Architectural Approach
The project will follow **Clean Architecture** principles to ensure a strict separation of concerns, testability, and maintainability.

### 1.1. Layer Definitions
- **Domain Layer (Pure Dart)**: 
    - `Entities`: Business objects (e.g., `User`, `Message`, `Chat`).
    - `UseCases`: Application-specific business rules (e.g., `SendMessageUseCase`, `LoginUseCase`).
    - `Repositories (Interfaces)`: Contracts for data operations.
- **Data Layer**:
    - `Repositories (Implementations)`: Orchestrates data from various sources.
    - `DataSources`: 
        - `Remote`: API calls via Dio and WebSocket.
        - `Local`: Secure storage for tokens and local caching.
    - `Models/DTOs`: JSON serialization/deserialization (using `freezed` and `json_serializable`).
    - `Mappers`: Conversion between DTOs and Entities.
- **Presentation Layer**:
    - `State Management`: BLoC (Business Logic Component) for predictable state transitions.
    - `UI`: Flutter Widgets and Screens following Material Design 3.
    - `Navigation`: `go_router` for declarative routing.

---

## 2. Tech Stack & Dependencies

| Category | Package | Purpose |
|-----------|---------|---------|
| **Network** | `dio` | REST API requests with interceptors for JWT management. |
| **Real-time**| `web_socket_channel` | WebSocket communication for real-time messages. |
| **State Mgmt**| `flutter_bloc` | Managing events and states. |
| **DI** | `get_it` | Dependency Injection for decoupling layers. |
| **Storage** | `flutter_secure_storage` | Encrypted storage for JWT access/refresh tokens. |
| **Models** | `freezed`, `json_serializable` | Immutable data classes and JSON mapping. |
| **Navigation**| `go_router` | Type-safe, declarative routing. |
| **UI/UX** | `flutter_riverpod` (optional) or `bloc` | Handling global state (e.g., Theme, Auth status). |
| **Utils** | `intl` | Date and time formatting. |

---

## 3. Project Structure

```text
lib/
├── core/
│   ├── api/                 # Dio client, API endpoints, Interceptors
│   ├── constants/           # App constants (strings, colors, sizes)
│   ├── di/                  # Dependency Injection setup (get_it)
│   ├── errors/              # Failure and Exception classes
│   ├── theme/               # Light and Dark theme definitions
│   └── utils/               # Common helpers and extensions
├── features/
│   ├── auth/
│   │   ├── data/            # AuthRepositoryImpl, AuthRemoteDataSource, AuthModels
│   │   ├── domain/          # UserEntity, LoginUseCase, AuthRepository
│   │   └── presentation/    # LoginBloc, RegisterBloc, LoginScreen, RegisterScreen
│   ├── chat/
│   │   ├── data/            # ChatRepositoryImpl, ChatRemoteDataSource, ChatModels
│   │   ├── domain/          # ChatEntity, MessageEntity, ChatUseCases, ChatRepository
│   │   └── presentation/    # ChatListBloc, ChatDetailBloc, ChatListScreen, ChatDetailScreen
│   ├── contacts/
│   │   ├── data/            # ContactsRepositoryImpl, ContactsRemoteDataSource
│   │   ├── domain/          # ContactEntity, SearchUserUseCase, ContactsRepository
│   │   └── presentation/    # ContactsBloc, ContactsScreen, UserSearchScreen
│   └── profile/
│       ├── data/            # ProfileRepositoryImpl, ProfileRemoteDataSource
│       ├── domain/          # ProfileEntity, UpdateProfileUseCase, ProfileRepository
│       └── presentation/    # ProfileBloc, ProfileScreen, EditProfileScreen
└── main.dart                # App entry point and initialization
```

---

## 4. Detailed Implementation Phases

### Phase 1: Infrastructure & Core (The Foundation)
- [ ] Initialize Flutter project and setup `pubspec.yaml`.
- [ ] Setup Folder Structure.
- [ ] Implement `Core API Client`:
    - Dio instance with base URL.
    - `AuthInterceptor`: Automatically adds `Bearer <token>` to headers.
    - `RefreshInterceptor`: Handles `401` by calling `/auth/refresh` and retrying the original request.
- [ ] Setup Dependency Injection (`get_it`).
- [ ] Implement App Theme (Light/Dark) and basic `AppColors`.
- [ ] Configure `go_router` for basic route skeleton.

### Phase 2: Authentication Feature
- [ ] **Domain**: Define `UserEntity`, `AuthRepository` interface, and UseCases (`Login`, `Register`, `Logout`, `Refresh`).
- [ ] **Data**: Implement `AuthRemoteDataSource`, `AuthRepositoryImpl`, and `AuthModels`.
- [ ] **Presentation**: 
    - Implement `AuthBloc` to handle session state (Unauthenticated $ightarrow$ Authenticated).
    - UI for `LoginScreen` and `RegisterScreen`.
    - Integrate `flutter_secure_storage` for token persistence.

### Phase 3: Profile & Contacts Feature
- [ ] **Domain**: Define `ProfileEntity`, `ContactEntity`, and UseCases for profile management and user search.
- [ ] **Data**: Implement `ProfileRepository` and `ContactsRepository`.
- [ ] **Presentation**:
    - UI for `ProfileScreen` and `EditProfileScreen`.
    - UI for `ContactsScreen` and `UserSearchScreen`.
    - BLoCs for handling profile updates and search results.

### Phase 4: Chat List & Management
- [ ] **Domain**: Define `ChatEntity` and UseCases (`GetChats`, `CreatePrivateChat`, `CreateGroupChat`).
- [ ] **Data**: Implement `ChatRepository` and API integration.
- [ ] **Presentation**:
    - UI for `ChatsListScreen` with preview of the last message.
    - UI for `CreateChatModal` (selection of users).
    - BLoC for managing the list of chats and their updates.

### Phase 5: Messaging & Real-time (The Core)
- [ ] **Domain**: Define `MessageEntity` and UseCases (`SendMessage`, `GetMessagesHistory`, `UpdateMessageStatus`).
- [ ] **Data**: 
    - Implement `MessageRepository` for REST history.
    - Implement `WebSocketClient`: 
        - Connection management.
        - Listener for `new_message` and `message_status` events.
        - Heartbeat (Ping/Pong) implementation.
- [ ] **Presentation**:
    - UI for `ChatDetailScreen` (Chat Bubbles, Input field).
    - Implement cursor-based pagination for loading older messages.
    - BLoC for real-time message updates and status changes.

### Phase 6: Polishing & QA
- [ ] Implement App-wide Error Handling (Custom Snackbars for API failures).
- [ ] Add Shimmer effects for loading states.
- [ ] Finalize Dark Theme.
- [ ] Performance profiling (60 FPS check).
- [ ] End-to-End testing of the user flow.

---

## 5. Verification & Testing
- **Unit Tests**: Test UseCases and Repository logic using `mocktail`.
- **Widget Tests**: Test critical UI components (e.g., Auth forms validation).
- **Integration Tests**: Full flow from Login $ightarrow$ Search $ightarrow$ Chat $ightarrow$ Message.
- **Manual Testing**: Verify WebSocket stability and token refresh behavior on Android devices.
