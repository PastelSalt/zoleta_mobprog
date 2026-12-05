# zoleta_mobprog facebook clone for Mobile Programming Activity of Kyle Zoleta

## Lab Activity 1A: File Structuring | Design Pattern

This project is a Flutter application designed following modular file structuring and clean component-based design patterns. Below is an overview of the key enhancements integrated into Lab Activity 1A:

### Enhancement 1: Image Area Widget Integration
The image display area within the newsfeed cards has been structured using a dedicated conditional widget block leveraging `ClipRRect` and `Image.asset()`. This isolates local image rendering, ensures consistent border radius clipping and layout scaling across posts, and provides a fallback placeholder container when no media is present.

### Enhancement 2: Dynamic User Profile Avatar Integration
User profile pictures are rendered dynamically through an upgraded `CircleAvatar` widget that accepts an optional `profileImagePath`. By evaluating whether a custom asset path is provided, the avatar seamlessly switches between displaying custom profile images (such as character avatars) and falling back to a default user icon, promoting high reusability across different author profiles.

### Enhancement 3: Widget-Based Action Buttons
The post interaction controls (Like count, Comment, and Share) were refactored from inline layout code into a dedicated, reusable stateless widget class named `NewsfeedActionButton`. This component-based design pattern encapsulates icon rendering, label formatting, and styling into a single modular unit, enhancing code readability, maintainability, and architectural cleanliness.

---

## Lab Activity 2A: List Widgets

This section covers the implementation of dynamic list views, list widgets, navigation items, and data-driven screen components for the Zoleta Social application:

### Enhancement 1: Dynamic Posts with Values, Dates, and Image Placeholders
Posts are managed dynamically using a structured `PostModel` data class and rendered efficiently via `ListView.builder`. Each post dynamically assigns unique author names, post contents, specific interaction metrics (like counts), timestamps, and conditional media flags (`hasImage`), allowing seamless support for both text-only updates and media-rich posts.

### Enhancement 2: Dynamic AppBar Title
The application's top navigation `AppBar` features a dynamic title that automatically updates based on the currently active tab in the bottom navigation bar. Whether navigating between Home ("Zoleta Social"), Friends, Notifications, or Menu, the header reflects the active context instantly.

### Enhancement 3: Expanded Bottom Navigation Bar Items
The bottom navigation bar was expanded from two to four items (`Home`, `Friends`, `Notifications`, and `Menu`) with fixed type alignment and active/inactive color states. This provides users with core social media navigation flows and links directly to a fully populated notification activity feed.

### Enhancement 4: Custom Social Media Application Name
The application's identity was rebranded to **Zoleta Social** across the application configurations, app title, and main headers, establishing a cohesive branding for this custom mobile programming project.

### Enhancement 5: Custom Color Palette
A vibrant and modern color palette was introduced in [constant.dart](file:///home/moeko/Desktop/MoekoWorks/lab_activity_1a/lib/constant.dart), utilizing deep indigo primary accents (`#6C63FF`), dark navy slate surfaces (`#2A2E43`), soft lavender tints (`#E4E3FF`), and clean off-white backgrounds to deliver a polished visual aesthetic.

### Enhancement 6: Wireframe Image Placeholder & Extended Dataset
To replicate wireframe and production design specifications, a custom `WireframeImagePlaceholder` widget was implemented featuring a bordered box with diagonal cross lines (`X`) whenever a post specifies `Image = Yes` without a custom asset. Furthermore, the app has been populated with 10 detailed newsfeed posts and 20 realistic notifications with graduated timestamps ranging from "Just now" to "2 days ago".

---

## Lab Activity 3A: Layout Widgets

This section covers the profile screen built with layout widgets (`Stack`, `Column`, `Row`, `Padding`, `TabBar`, `TabBarView`, `GridView`) for the Zoleta Social application.

### Enhancement 1: Custom Profile Name with Asset and Network Images
The profile name is customized to **Sana Natori**, shown in the header and on each profile post. The profile avatar and cover banner now use local asset images. `PostCard` still accepts network URLs, and when an image value is empty it falls back to a default `Icon(Icons.person)` avatar.

### Enhancement 2: Customized Followers and Following Counts
The profile header shows custom follower and following counts (`3K` followers and `500` following) in a `Row`, with bold numbers and lighter labels. Follow and Message buttons sit below them in a `Row`.

### Enhancement 3: Reusable Newsfeed Card as Profile Posts
The Posts tab reuses the `PostCard` widget from the newsfeed to build profile posts. Each post sets `hasImage: true` and an `imagePath` to show a Sana Natori figure image, so the same card serves both the wall and the profile.

### Enhancement 4: About Tab
The About tab is built with a `Padding` and `CustomText` block that describes Sana Natori: her nurse theme, her virtual sanatorium, her fans being called Sensee, and her YouTube debut on March 16, 2018.

### Enhancement 5: Photos Tab with GridView
The Photos tab uses `GridView.count` with two columns, 10 px spacing and padding. It shows three distinct figure images from the assets, with `BoxFit.cover` to keep each image filling its cell.

---

## Lab Activity 4A: Screen Navigation & Post Detail View

This section covers the implementation of item screen routing, detailed post views, interactive likes, and notification UI enhancements for the Zoleta Social application:

### Enhancement 1: Clickable Post Cards
The `PostCard` widget was made clickable by encapsulating its contents within an `InkWell` callback [same as the Notification]. Tapping any post card across the home newsfeed or profile wall triggers `Navigator.push` to navigate seamlessly to `DetailScreen`, passing the author name, post content, timestamp, like count, media URL, and avatar URL.

### Enhancement 2: Dynamic Notification Icon and Structured Layout
The `CustomInfo` widget was revised to render author profile images dynamically (`CircleAvatar` with `AssetImage` or `NetworkImage`) while gracefully falling back to a default `Icons.person` icon when no avatar image is supplied. Furthermore, post items display an inline author icon alongside `Posted: <post>` content, italic descriptions, and timestamps, matching wireframe design specifications.

### Enhancement 3: Interactive Like Counter on Detail Screen
The `DetailScreen` component was converted into a stateful widget (`StatefulWidget`) with local state management for interaction metrics. Tapping the Like button (`TextButton.icon`) dynamically toggles the liked state and increments the `_likesCount` in real time, updating the UI count label instantly (e.g. from 2000 to 2001).
