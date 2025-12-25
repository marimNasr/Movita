# Home Screen Refactoring

## Changes Made

### 1. **Separated Widgets into Individual Files**

Created dedicated widget files in `lib/presentation/widgets/HomeWidgets/`:

- **`greeting_header.dart`** - User greeting component
  - Displays "Hello, [First Name]!" with user data
  - Falls back to "Hello!" if no user data available
  - Supports both Firebase User and TMDB User
  - Clean, reusable widget with proper null handling

- **`home_app_bar.dart`** - Custom AppBar component
  - Fixed height (64px) for consistency
  - Proper padding (left: 4px, top: 8px)
  - No back button (automaticallyImplyLeading: false)
  - Clean background with no elevation

- **`home_tab_bar.dart`** - Custom TabBar component
  - Styled tabs with proper spacing
  - Active tab: white color with pink indicator
  - Inactive tab: gray color
  - Fixed indicator weight (3px) and proper sizing
  - Horizontal padding (16px)
  - Bottom border for visual separation

- **`movies_tab_view.dart`** - Movies content view
  - Scrollable content with padding (16px)
  - Placeholder UI with icon and message
  - Ready for actual movie data integration

- **`tv_shows_tab_view.dart`** - TV shows content view
  - Scrollable content with padding (16px)
  - Placeholder UI with icon and message
  - Ready for actual TV show data integration

- **`home_widgets.dart`** - Barrel file for easy imports

### 2. **Improved Design & Padding**

#### AppBar
- **Before:** Inconsistent padding with `ScreenSize.width * 0.06` and `ScreenSize.height * 0.02`
- **After:** Fixed padding of `4px` left and `8px` top, fixed height of `64px`

#### TabBar
- **Before:** Scrollable tabs with basic styling
- **After:** 
  - Fixed tabs (not scrollable) for 2-tab layout
  - Proper indicator styling (3px weight, pink color)
  - Better label styles (16px font, weight 600 for active, 400 for inactive)
  - Horizontal padding of 16px
  - Visual separator line at bottom

#### Content Area
- **Before:** Empty column with large spacing
- **After:** 
  - Full TabBarView with proper content
  - Each tab has 16px padding
  - Scrollable content areas
  - Placeholder UI with icons and messages

### 3. **Code Quality Improvements**

- ✅ **Single Responsibility:** Each widget has one clear purpose
- ✅ **Reusability:** Widgets can be used in other screens
- ✅ **Maintainability:** Easy to find and modify specific components
- ✅ **Documentation:** Each file has clear comments
- ✅ **Consistency:** Fixed padding values instead of screen-size calculations
- ✅ **Type Safety:** Proper null handling with nullable types

### 4. **File Structure**

```
lib/presentation/
├── screens/
│   └── Home/
│       └── home.dart (Main screen - simplified to 50 lines)
└── widgets/
    └── HomeWidgets/
        ├── greeting_header.dart (User greeting)
        ├── home_app_bar.dart (Custom AppBar)
        ├── home_tab_bar.dart (Custom TabBar)
        ├── movies_tab_view.dart (Movies content)
        ├── tv_shows_tab_view.dart (TV shows content)
        └── home_widgets.dart (Barrel file)
```

## Usage

### Import Method 1 - Individual Imports
```dart
import 'package:movita/presentation/widgets/HomeWidgets/greeting_header.dart';
import 'package:movita/presentation/widgets/HomeWidgets/home_app_bar.dart';
// ... etc
```

### Import Method 2 - Barrel Import (Recommended)
```dart
import 'package:movita/presentation/widgets/HomeWidgets/home_widgets.dart';
```

## Design Specs

### Colors
- **Primary:** White (#FFFFFF)
- **Secondary/Accent:** Pink (#F74470)
- **Background:** Dark Gray (#161616)
- **Neutral:** Gray (#808080)

### Spacing
- **AppBar height:** 64px
- **AppBar padding:** 4px left, 8px top
- **TabBar height:** 48px
- **TabBar padding:** 16px horizontal
- **Content padding:** 16px all sides
- **Section spacing:** 16px

### Typography
- **Greeting:** displayMedium (30px), weight 600
- **Tab labels:** 16px, weight 600 (active) / 400 (inactive)
- **Section titles:** displaySmall (24px), weight 600
- **Body text:** bodyLarge (16px)

## Next Steps

To fully implement the home screen:

1. **Add actual movie data:**
   - Replace placeholder in `movies_tab_view.dart`
   - Add movie cards/lists
   - Implement API integration

2. **Add actual TV show data:**
   - Replace placeholder in `tv_shows_tab_view.dart`
   - Add TV show cards/lists
   - Implement API integration

3. **Add navigation:**
   - Detail screens for movies/shows
   - Search functionality
   - Filters/categories

4. **Add interactions:**
   - Pull-to-refresh
   - Infinite scroll
   - Like/favorite buttons

## Testing

Run the app to see the changes:
```bash
flutter run
```

All widgets are error-free and ready to use! ✅
