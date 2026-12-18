# Book Exchange CSCI 4311 Group Project — Section 1 · Group 4· Topic 4: Book Exchange

## Members
1. Nur Athirah Hafiyah binti Ahmad Hamidi (2316770) — built: Home screen, search & filters, Favourites Only (E1), and ConditionBadge widget
2. Nur Aleya Syafiqah binti Mohd Nazri (2316604) — built: My Listings screen and Add/Edit listing form with validation
3. Sharifah Sheril Damia binti Syed Izzuddin (2315926) — built: Book Details screen & clipboard copy (E6), Book model, and app theme
4. Nur Athirah binti Jasnizan (2313190) — built: Bottom navigation shell, shared state, SharedPreferences persistence, Profile screen & stats cards (E3), and About screen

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

## B. Demo videos
| Member | Demonstrates | Link |
|---|---|---|
| Nur Athirah Hafiyah |  Home screen, search bar, condition filter, favourites | https://youtu.be/7-IafkiXGAM |
| Nur Aleya Syafiqah| Adding, Editing, Deleting & Validating Book Listings | https://youtu.be/Y4Sx3GjGyJA |
| Sharifah Sheril Damia| Book Details Page, E6 - One Tap Detail Copy | https://youtu.be/67wLA2sOKx8 |
| Nur Athirah Jasnizan| Navigation, Data Persistence & User Profile Features | https://youtu.be/Ap3a44muop0 |

**Full project presentation:*** | https://youtu.be/tfQ6vROUWEg

## C. Features Checklist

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

## D. Team Contributions

| Member Name | Matric No. | Files / Screens | Key Features Built |
| :--- | :--- | :--- | :--- |
| **Nur Athirah Hafiyah binti Ahmad Hamidi** | 2316770 | `home_screen.dart`, `condition_badge.dart` | Home catalog feed, title/category search bar, `FilterChip` for favourites, `DropdownButton` condition filter, `ConditionBadge` widget, and favourite toggling (E1) |
| **Sharifah Sheril Damia binti Syed Izzuddin** | 2315926 | `book_details_screen.dart`, `main.dart`, `book.dart` | `Book` data model, sample textbooks, and Book Details screen with one-tap clipboard copy (E6) |
| **Nur Aleya Syafiqah binti Mohd Nazri** | 2316604 | `add_edit_listing_screen.dart`, `my_listings_screen.dart` | Add and edit textbook listing form with input validation, and My Listings screen to view, edit, or delete posted books |
| **Nur Athirah binti Jasnizan** | 2313190 | `profile_screen.dart`, `about_screen.dart`, `shell_screen.dart`| Bottom navigation bar, shared state across the screen, saving/loading books locally (`SharedPreferences`), student profile screen with live book/sales stats (E3), avatar ring double-tap gesture, `Edit Profile` dialog, About screen |
