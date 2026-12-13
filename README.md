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
