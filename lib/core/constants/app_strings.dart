import 'package:flutter/widgets.dart';

import '../../features/products/data/product_models.dart';

class AppStrings {
  const AppStrings();

  String get appName => 'Mubadel';
  String get tagline => 'Your space to swap';
  String get slogan => 'Let what you don\'t need find a new owner';
  String get start => 'Start';

  String get navHome => 'Home';
  String get navFavorites => 'Favorites';
  String get navAdd => 'Add';
  String get navMessages => 'Messages';
  String get navProfile => 'Profile';

  String get retry => 'Try again';
  String get errorGeneric => 'Something went wrong, try again';
  String get emptyNoResults => 'No results';
  String get loading => 'Loading...';
  String get currencyEgp => 'EGP';

  String get configMissingTitle => 'Missing configuration';
  String get configMissingBody =>
      'Supabase keys are missing. Add env.json to the project root and run with --dart-define-from-file=env.json';

  String get conditionNew => 'New';
  String get conditionLikeNew => 'Like new';
  String get conditionUsed => 'Used';

  String get listingBoth => 'Sell or swap';
  String get listingSwap => 'Swap only';
  String get listingSale => 'Sale only';
  String get priceSwap => 'For swap';

  String get statusAvailable => 'Available';
  String get statusReserved => 'Reserved';
  String get statusSwapped => 'Swapped';
  String get statusSold => 'Sold';

  String get cancel => 'Cancel';
  String get confirm => 'Confirm';
  String get save => 'Save';
  String get viewAll => 'View all';
  String ratingsCount(String num) => '($num reviews)';

  String get loginTitle => 'Log in';
  String get loginSubtitle => 'Enter your details to access your account';
  String get email => 'Email';
  String get emailHint => 'Enter your email';
  String get password => 'Password';
  String get passwordHint => 'Enter your password';
  String get rememberMe => 'Remember me';
  String get forgotPassword => 'Forgot password?';
  String get loginButton => 'Log in';
  String get noAccount => 'New here?';
  String get signUpNow => 'Sign up';

  String get signupTitle => 'Create account';
  String get signupSubtitle => 'Fill in your details to create your account';
  String get fullName => 'Full name';
  String get fullNameHint => 'Enter your full name';
  String get phone => 'Phone number';
  String get phoneHint => '010xxxxxxxx';
  String get governorate => 'Governorate';
  String get selectGovernorate => 'Select governorate';
  String get address => 'Address';
  String get addressHint => 'Enter your address';
  String get createAccount => 'Create account';
  String get haveAccount => 'Already have an account?';
  String get loginNow => 'Log in';

  String get errEmailInvalid => 'Enter a valid email';
  String get errPasswordShort => 'Password must be at least 6 characters';
  String get errRequired => 'This field is required';
  String get errPhoneInvalid => 'Enter a valid Egyptian mobile number';
  String get errNameShort => 'Name must be at least 3 characters';
  String get errInvalidCredentials => 'Incorrect email or password';
  String get errEmailTaken => 'This email is already registered';
  String get errInvalidCode => 'The code is invalid or expired';
  String get errNetwork => 'No internet connection';
  String get errPasswordsMismatch => 'Passwords do not match';

  String get forgotTitle => 'Forgot password?';
  String get forgotSubtitle =>
      'Enter your email and we\'ll send you a reset code';
  String get sendCode => 'Send code';
  String get resetTitle => 'Reset password';
  String resetSubtitle(String email) =>
      'Enter the code sent to $email and your new password';
  String get code => 'Code';
  String get codeHint => 'Enter the 6-digit code';
  String get newPassword => 'New password';
  String get confirmPassword => 'Confirm password';
  String get savePassword => 'Save password';
  String get backToLogin => 'Back to login';
  String get splashLanguage => 'English';

  String get searchHint => 'What are you looking for today?';
  String get bannerText =>
      'What you don\'t need could be a treasure to someone else';
  String get bannerButton => 'Start swapping';
  String get browseCategories => 'Browse categories';
  String get featured => 'Picks you may like';

  String get searchTitle => 'Search';
  String get filterCategory => 'Category';
  String get filterType => 'Type';
  String get filterCondition => 'Condition';
  String get filterAll => 'All';
  String get filterSale => 'Sale';
  String get filterSwap => 'Swap';

  String get productDetailsTitle => 'Product details';
  String get productDetailsSubtitle =>
      'Review the details before sending an offer';
  String get ownerSection => 'Product owner';
  String memberSince(String year) => 'Member since $year';
  String get makeOffer => 'Offer a swap';
  String get buy => 'Buy';
  String get messageSeller => 'Message seller';
  String get edit => 'Edit';
  String get delete => 'Delete';
  String get deleteConfirmTitle => 'Delete product';
  String get deleteConfirmBody =>
      'Are you sure you want to delete this product?';
  String get productUnavailable => 'This product is currently unavailable';
  String get offerSent => 'Your offer was sent';
  String get categoryLabel => 'Category';
  String get conditionLabel => 'Condition';

  String get addProductTitle => 'Add your product';
  String get addProductSubtitle => 'Give your item a new life';
  String get editProductTitle => 'Edit product';
  String get productImages => 'Product photos';
  String get addImages => 'Add photos';
  String get photoTip => 'Shoot the product in good lighting';
  String get productData => 'Product details';
  String get productName => 'Product name';
  String get productNameHint => 'e.g. Samsung A54 phone';
  String get descriptionLabel => 'Description';
  String get descriptionHint => 'Describe the product and its condition';
  String get selectCategory => 'Select category';
  String get productCondition => 'Condition';
  String get howToList => 'How do you want to list it?';
  String get priceLabel => 'Asking price (EGP)';
  String get priceHint => 'e.g. 500';
  String get publish => 'Publish product';
  String get saveChanges => 'Save changes';

  String get errImagesRequired => 'Add at least one photo';
  String get errCategoryRequired => 'Select a category';
  String get errPriceRequired => 'Enter the price';
  String get errConditionRequired => 'Select the condition';
  String get maxImages => 'Maximum 6 photos';
  String get coverLabel => 'Cover';
  String get camera => 'Camera';
  String get gallery => 'Gallery';

  String get productPublished => 'Product published';
  String get productSaved => 'Changes saved';
  String get productDeleted => 'Product deleted';
  String get listingSaleShort => 'For sale';
  String get listingSwapShort => 'For swap';

  String get favoritesTitle => 'Favorites';
  String get favoritesSubtitle => 'Products you saved';
  String get noFavorites => 'Nothing in favorites yet';
  String get noFavoritesHint => 'Tap the heart to save products';
  String get noProducts => 'No products';

  String get buyRequestTitle => 'Buy request';
  String get cashOnDelivery => 'Cash on delivery';
  String get noteOptional => 'Note (optional)';
  String get noteHint => 'Write a note to the seller';
  String get sendBuyRequest => 'Send buy request';
  String get buyRequestSent => 'Buy request sent';

  String get makeOfferTitle => 'Offer a swap';
  String get makeOfferSubtitle => 'Pick one of your items in exchange';
  String get requestedProduct => 'Requested product';
  String byOwner(String name, String city) => 'By $name · $city';
  String byOwnerNoCity(String name) => 'By $name';
  String get chooseYourProduct => 'Choose the item you\'ll offer';
  String get noProductsToOffer => 'You have no available products';
  String get noProductsToOfferHint =>
      'Add a product first so you can offer it';
  String get addProduct => 'Add product';
  String get cashDiff => 'Cash difference (optional)';
  String get cashDiffHint => 'e.g. I\'ll add EGP 2,500';
  String get cashDiffNote =>
      'The final difference is agreed between both parties.';
  String get sendSwapOffer => 'Send swap offer';
  String get swapOfferSent => 'Swap offer sent';
  String get errSelectProduct => 'Choose a product to swap';

  String get messagesTitle => 'Messages';
  String get messagesSubtitle => 'Your chats and offers in one place';
  String get tabConversations => 'Chats';
  String get tabOffers => 'Offers';
  String get offersIncoming => 'Incoming';
  String get offersOutgoing => 'Outgoing';
  String get accept => 'Accept';
  String get reject => 'Reject';
  String get cancelOffer => 'Cancel offer';
  String get openChat => 'Open chat';
  String get offerBuyLabel => 'Buy';
  String offerCash(String amount) => 'Cash difference: $amount';
  String offerWith(String name) => 'With $name';

  String get offerStatusPending => 'Pending';
  String get offerStatusAccepted => 'Accepted';
  String get offerStatusRejected => 'Rejected';
  String get offerStatusCancelled => 'Cancelled';
  String get offerStatusCompleted => 'Completed';
  String get noIncomingOffers => 'No incoming offers';
  String get noOutgoingOffers => 'No outgoing offers';
  String get offerAccepted => 'Offer accepted';
  String get offerRejected => 'Offer rejected';
  String get offerCancelled => 'Offer cancelled';
  String get noConversations => 'No conversations yet';
  String get noConversationsHint =>
      'Message a seller from a product page to start chatting';
  String get dealAcceptedSwap => '✓ Swap request accepted';
  String get dealAcceptedBuy => '✓ Purchase request accepted';
  String get dealCompleted => 'Deal completed successfully 🎉';
  String get dealCancelled => 'The deal was cancelled';
  String get swapDetails => 'Swap details';
  String get buyDetails => 'Request details';

  String get today => 'Today';
  String get yesterday => 'Yesterday';
  String get typeMessage => 'Type a message...';
  String get viewProduct => 'View product';

  String get confirmComplete => 'Confirm deal completion';
  String get cancelDeal => 'Cancel the deal';
  String get confirmCompleteBody =>
      'Was the deal really completed? Product statuses will be updated.';
  String get cancelDealBody =>
      'The deal will be cancelled and products made available again. Sure?';
  String get dealCompletedSnack => 'Deal confirmed as completed';
  String get dealCancelledSnack => 'Deal cancelled';

  String rateExperience(String name) => 'Rate your experience with $name';
  String get rateNow => 'Rate now';
  String get writeComment => 'Write a comment (optional)';
  String get submitReview => 'Submit review';
  String get reviewSent => 'Thanks for your review';
  String get errChooseRating => 'Choose a star rating';
  String get callPeer => 'Call';
  String get phoneUnavailable => 'Phone number unavailable';

  String get profileTitle => 'Profile';
  String get verifiedMember => 'Verified Mubadel member';
  String get statRating => 'Rating';
  String get statSwaps => 'Swaps';
  String get statItems => 'Items';
  String get myItems => 'My items';
  String get userItems => 'Items';
  String get tabMyProducts => 'My products';
  String get tabMyReviews => 'My reviews';
  String get tabProducts => 'Products';
  String get tabReviews => 'Reviews';
  String get subForSwap => 'For swap';
  String get subForSale => 'For sale';
  String get subForBoth => 'Sell or swap';
  String get subDone => 'Completed';
  String get noReviews => 'No reviews yet';
  String get noMyProducts => 'No products yet';

  String get settingsTitle => 'Settings';
  String get settingsSubtitle => 'Manage your account and preferences';
  String get editProfileTitle => 'Edit profile';
  String get changePhoto => 'Change photo';
  String get languageLabel => 'Language';
  String get langArabic => 'Arabic';
  String get langEnglish => 'English';
  String get logout => 'Log out';
  String get logoutConfirm => 'Are you sure you want to log out?';
  String get profileSaved => 'Changes saved';
  String get accountSection => 'Account';
  String get browseAsGuest => 'Browse as guest';
}

const _strings = AppStrings();

extension L10nX on BuildContext {
  AppStrings get l10n => _strings;
  String get lang => 'en';
}

extension ProductLabels on AppStrings {
  String condition(ProductCondition c) => switch (c) {
        ProductCondition.newItem => conditionNew,
        ProductCondition.likeNew => conditionLikeNew,
        ProductCondition.used => conditionUsed,
      };

  String listing(ListingType t) => switch (t) {
        ListingType.both => listingBoth,
        ListingType.swap => listingSwap,
        ListingType.sale => listingSale,
      };

  String productStatus(ProductStatus s) => switch (s) {
        ProductStatus.available => statusAvailable,
        ProductStatus.reserved => statusReserved,
        ProductStatus.swapped => statusSwapped,
        ProductStatus.sold => statusSold,
      };
}

