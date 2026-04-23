# Mounet App - Remaining Fixes & Next Steps

## ✅ Completed
1. Created all main screens from wireframes
2. Added AppState for data persistence
3. Created reusable BottomNavBar widget  
4. Updated Account screen to save changes persistently

## 🔧 Fixes Still Needed

### High Priority
1. **Apply BottomNavBar widget to ALL screens** - Replace the custom bottom nav in each screen with the reusable `BottomNavBar` widget
   - Files to update: home_screen.dart, all_listings_screen.dart, all_products_screen.dart, add_post_screen.dart, all_chats_screen.dart

2. **Integrate AppState for chat read status** - Update all_chats_screen.dart to use AppState.chatReadStatus instead of local state

3. **Integrate AppState for notification read status** - Update notification_history_screen.dart to use AppState.notificationReadStatus

4. **Fix chat messages persistence** - Update chat_detail_screen.dart to use AppState.chatMessages

5. **Implement search functionality**
   - All Listings: Filter by title/description
   - All Products: Filter by name
   - All Chats: Filter by user name

### Additional Screens from Wireframes  
Based on your wireframes (p1-p4.png), you still need:
- Individual Listing Detail page
- Individual Product Detail page  
- Add Listing page
- Received Orders page
- Placed Orders page
- Delivery Address Change page
- Order Confirmation page

## 📝 Implementation Guide

### To replace bottom nav in a screen:
```dart
// At top of file
import '../widgets/bottom_nav_bar.dart';

// Replace bottomNavigationBar
bottomNavigationBar: const BottomNavBar(selectedIndex: X),
// where X is: 0=cart, 1=notifications, 2=add, 3=chat, 4=account

// Remove the old _buildBottomNavBar() and _buildNavItem() methods
```

### To use AppState:
```dart
import '../app_state.dart';

final AppState _appState = AppState();

// For chat read status
bool isUnread = _appState.isChatUnread(chatId);
_appState.markChatAsRead(chatId);

// For notifications
bool isUnread = _appState.isNotificationUnread(notificationId);
_appState.markNotificationAsRead(notificationId);
```

### To implement search:
```dart
List<Item> get _filteredItems {
  if (_searchController.text.isEmpty) return _allItems;
  return _allItems.where((item) =>
    item.name.toLowerCase().contains(_searchController.text.toLowerCase())
  ).toList();
}

// In ListView.builder
itemCount: _filteredItems.length,
itemBuilder: (context, index) => _buildCard(_filteredItems[index]),
```

## 🎯 Next Session Plan
1. Apply BottomNavBar to all remaining screens
2. Integrate AppState throughout
3. Implement search filtering
4. Build remaining detail pages
