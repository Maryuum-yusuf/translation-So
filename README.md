# Translation App - Somali to English

Waxaa ku jira authentication system iyo favorites functionality.

## 🚀 Features

### Authentication System
- **Login/Registration**: Users waxay sameyn karaan account cusub ama soo galaan
- **JWT Tokens**: Secure authentication using JSON Web Tokens
- **User-specific favorites**: Each user has their own favorites

### Translation Features
- **Somali to English translation**: Real-time translation
- **Speech recognition**: Voice input for Somali text
- **Favorites system**: Save important translations
- **History**: Track all translations

## 📱 User Flow

### 1. First Time User
1. User wuxuu furay app-ka
2. App-ka wuxuu ku tusin doonaa **Login Screen**
3. User wuxuu taabtaa **"Diiwaangeli"** button
4. Wuxuu buuxin doonaa registration form:
   - Magaca isticmaalaha
   - Email
   - Furaha
   - Xaqiiji furaha
5. Markii uu diiwaangeliyo, wuxuu ku soo galayaa app-ka

### 2. Returning User
1. User wuxuu furay app-ka
2. App-ka wuxuu ku tusin doonaa **Login Screen**
3. Wuxuu gelin doonaa email iyo furaha
4. Markii uu soo galo, wuxuu ku soo galayaa app-ka

### 3. Favorites Functionality
1. **Marka user-ka aan login sameynin**:
   - Markuu taabto "Fav" button
   - Waxaa la tusin doonaa message: "Iska diiwaangeli si aad u keydiso waxyaabaha aad jeceshahay"
   - Login screen ayaa la tusin doonaa

2. **Marka user-ka login sameeyay**:
   - Markuu taabto "Fav" button
   - Translation-ka waxaa lagu kaydinayaa favorites-ka
   - User wuxuu ka heli karaa favorites-ka qeybta "Favorites"

## 🔧 Technical Implementation

### Backend (Flask)
- **Authentication endpoints**:
  - `POST /auth/register` - Diiwaangeli user cusub
  - `POST /auth/login` - Soo gal
- **Favorites endpoints** (require authentication):
  - `GET /favorites` - Ka soo qaad user favorites
  - `POST /favorite` - Ku dar favorite
  - `DELETE /favorites/:id` - Tirtir favorite

### Frontend (Flutter)
- **Authentication screens**:
  - `LoginScreen` - Soo gal
  - `RegisterScreen` - Diiwaangeli
- **Authentication service**:
  - `AuthService` - Handle login, registration, token management
- **Protected screens**:
  - `FavoritesScreen` - Requires authentication
  - Translation screen favorite button - Requires authentication

## 🛠️ Setup Instructions

### Backend Setup
```bash
cd backend
pip install -r requirements.txt
python app.py
```

### Frontend Setup
```bash
flutter pub get
flutter run
```

## 📊 Database Schema

### Users Table (In-memory for demo)
```json
{
  "id": "uuid",
  "username": "string",
  "email": "string", 
  "password": "hashed_string",
  "created_at": "datetime"
}
```

### Translations Table (In-memory for demo)
```json
{
  "id": "uuid",
  "original_text": "string",
  "translated_text": "string",
  "timestamp": "datetime",
  "is_favorite": "boolean",
  "user_id": "uuid (for favorites)"
}
```

## 🔐 Security Features

- **Password hashing**: SHA-256 hashing for passwords
- **JWT tokens**: 30-day expiration
- **Authentication headers**: Bearer token required for protected endpoints
- **User isolation**: Each user only sees their own favorites

## 🎯 User Experience

### Somali Language Support
- All UI text in Somali
- Error messages in Somali
- User-friendly messages

### Authentication Flow
- Seamless login/registration
- Automatic token management
- Graceful error handling

### Favorites Integration
- Clear messaging when authentication required
- Easy navigation to login/registration
- Persistent favorites across sessions

## 🚀 Future Enhancements

- Database integration (PostgreSQL/MongoDB)
- Password reset functionality
- Email verification
- Social login (Google, Facebook)
- Offline favorites support
- Push notifications for new translations
