# 📚 Book Exchange

## A. How to run the Application
* Flutter app must already be installed and an emulator or physical device connected.

1. Clone the repository:
   git clone https://github.com/athirahhafiyah/bookExchange.git

2. Navigate to the project folder:
   cd bookExchange

3. Install dependencies:
   flutter pub get

4. Run the application (on Android emulator or connected device):
   flutter run

5. Alternatively, run the application using Google Chrome:
   flutter run -d chrome


## B. Features Checklist

### Core Features

- ✅ **Four Screens:** Home page, My Listings page, Add/Edit Listings page, Profile/About page.

- ✅ **Model Class:** Book model to represent book information.

- ✅ **Full CRUD:**
  - Create – Add a new book listing.
  - Read – View book listings and individual details.
  - Update – Edit existing book information.
  - Delete – Remove a listing with a confirmation dialog.

- ✅ **Data Survives a Restart:** Used `shared_preferences` to save book listings locally.

- ✅ **Search or Filter:** Search books by title and filter books by their conditions.

- ✅ **Form Validation:**
  - Book title cannot be empty.
  - Price must be a valid number greater than RM0.
  - Contact information must follow a valid email or phone number format.

- ✅ **Reusable Custom Widget:** `ConditionBadge`, reused in the Home Screen and Favourites view to display book conditions.

### Extensions

- ✅ **E1 – Favourite / Pin Items + "Favourites Only" Filter**

- ✅ **E3 – Stats Card**

- ✅ **E6 – Copy Item Details to Clipboard**

## Team Contributions

| Member Name | Matric No. | Files / Screens | Key Features Built |
| :--- | :--- | :--- | :--- |
| **Nur Athirah Hafiyah binti Ahmad Hamidi** | 2316770 | `home_screen.dart`, `condition_badge.dart` | Home catalog feed, title/category search bar, `FilterChip` for favourites, `DropdownButton` condition filter, `ConditionBadge` widget, and favourite toggling (E1) |
| **Sharifah Sheril Damia binti Syed Izzuddin** | 2315926 | `shell_screen.dart`, `main.dart`, `book.dart` | Bottom navigation bar, shared state across the screen, saving/loading books locally (`SharedPreferences`), `Book` data model, and sample textbooks |
| **Nur Aleya Syafiqah binti Mohd Nazri** | 2316604 | `add_edit_listing_screen.dart`, `my_listings_screen.dart` | Add and edit textbook listing form with input validation, and My Listings screen to view, edit, or delete posted books |
| **Nur Athirah binti Janizan** | 2313190 | `profile_screen.dart`, `about_screen.dart`, `book_details_screen.dart` | Student profile screen with live book/sales stats (E3), avatar ring double-tap gesture, `Edit Profile` dialog, Book Details screen with one-tap clipboard copy (E6), and About screen |