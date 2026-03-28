# Random Quote Generator - Project Documentation

Yeh document "Random Quote Generator" project ki complete details, technologies, aur architecture ko explain karta hai.

---

## 1. Project Introduction
Yeh ek Flutter application hai jo users ko inspirational aur motivational quotes dikhati hai. Is mein modern UI/UX principles use kiye gaye hain taake user experience behtareen ho.

---

## 2. Technologies & Packages (Kya chezain use hui hain)
Is project mein following main packages aur technologies use hui hain:

*   **Flutter (SDK 3.11.1+):** Mobile application development ke liye framework.
*   **Provider (State Management):** Application ke data flow aur state ko manage karne ke liye.
*   **Google Fonts:** Custom fonts (Montserrat, etc.) use karne ke liye.
*   **Share Plus:** Quotes ko doosre platform (WhatsApp, Facebook, etc.) par share karne ke liye.
*   **Flutter Animate:** UI elements ko smooth animations dene ke liye.
*   **Shared Preferences:** Agar koi data locally save karna ho (Future-proofing).
*   **Haptic Feedback:** Button press par tactile feedback (vibration) dene ke liye.

---

## 3. Project Architecture (MVVM)
Is project ko **MVVM (Model-View-ViewModel)** pattern par banaya gaya hai, jo ke industry-standard hai:

1.  **Model (`lib/models/quote.dart`):** Quote ka structure define karta hai (text aur author).
2.  **View (`lib/views/`):** Application ka UI (User Interface) yahan hota hai.
3.  **ViewModel (`lib/view_models/quote_view_model.dart`):** UI aur Data ke darmiyan bridge ka kaam karta hai. Logical operations yahan perform hotay hain.
4.  **Service (`lib/services/`):** Data fetch karne (Local list ya API) ke liye use hota hai.

---

## 4. Folder Structure (File system)
*   `lib/core/theme/`: Theme aur colors ki configuration.
*   `lib/models/`: Data models.
*   `lib/services/`: Data sources (Local quotes).
*   `lib/view_models/`: State management logic.
*   `lib/views/`: Screen aur UI widgets.
*   `assets/`: Icons aur images.

---

## 5. Step-by-Step Workflow (Kaisy kaam karta hai)

### Step 1: Data Preparation
Sab se pehle `LocalQuotes` class mein 50+ motivational quotes ko `List<Quote>` mein save kiya gaya hai. Har quote mein ek "text" aur ek "author" name hai.

### Step 2: ViewModel Initialization
Jab app start hoti hai, `QuoteViewModel` initialize hota hai. Yeh `QuoteService` ke zariye quotes fetch karta hai aur pehla random quote select kar leta hai.

### Step 3: UI Rendering
`main.dart` mein `MultiProvider` use kiya gaya hai taake `QuoteViewModel` poori app mein available ho. `HomeView` screen par `Consumer` widget use hota hai jo ViewModel mein kisi bhi tabdeeli (change) ko listen karta hai aur UI ko update karta hai.

### Step 4: User Interaction
*   **New Quote Button:** Jab user "NEW QUOTE" button press karta hai, ViewModel ki `fetchNextQuote()` method call hoti hai. Yeh random list se naya quote select karti hai aur `notifyListeners()` call karti hai jis se screen foran refresh ho jati hai.
*   **Copy Quote:** User quote ko clipboard par copy kar sakta hai.
*   **Share Quote:** `share_plus` package use karte hue user quote ko share kar sakta hai.

### Step 5: Animations & UX
`Flutter Animate` ke zariye Quote card par "Fade In" aur "Slide" effects lagaye gaye hain. Saath hi Haptic feedback use kiya gaya hai taake button press karne ka feel premium ho.

---

## 6. Key Features
1.  **Modern Dark Theme:** Gradient backgrounds aur decorative orbs ke sath.
2.  **Randomization:** Har baar naya aur unique quote milta hai.
3.  **Interactive UI:** Copy, Share aur Refresh options ke sath.
4.  **Responsive Design:** Mukhtalif mobile screen sizes par sahi chalta hai.

---

**Tayyar karda:** Gemini CLI Assistant
**Date:** March 17, 2026
