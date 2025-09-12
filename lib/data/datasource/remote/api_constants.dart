import 'package:perfect_wedding_planner/index.dart';

const pkId = 'id';
const pkWId = 'w-id';
const pkAttachment = 'attachment';
const pkSegment = 'segment';
const qkPage = "page";
const qkLimit = "limit";
const qkLanguage = "language";

const pkFCMToken = 'fcm-token';

/*Custom URL*/
const fullPath = "full-path";

const String baseUrl = String.fromEnvironment(ekBaseUrl);

const _prefixApiApp = 'api/app';

const _prefixAppAuth = '$_prefixApiApp/auth';
const _prefixUser = '$_prefixApiApp/user';
const _prefixWedding = '$_prefixApiApp/wedding';
const _prefixBlog = '$_prefixApiApp/blog';
const _prefixSubscription = '$_prefixApiApp/subscription';
const _prefixQuestionaries = '$_prefixApiApp/questionnaires';

const _prefixUserProfile = '$_prefixUser/profile';
const _prefixUserContactUs = '$_prefixUser/contact-us';
const _prefixWeddingHome = '$_prefixWedding/${pkWId}/homepage';
const _prefixWeddingGuest = '$_prefixWedding/${pkWId}/guest';
const _prefixWeddingChecklist = '$_prefixWedding/${pkWId}/checklist';
const _prefixWeddingBudget = '$_prefixWedding/${pkWId}/budget';
const _prefixWeddingSupplier = '$_prefixWedding/${pkWId}/supplier';
const _prefixWeddingTimetable = '$_prefixWedding/${pkWId}/time-table';
const _prefixWeddingCountdown = '$_prefixWedding/${pkWId}/countdown';
const _prefixWeddingCategory = '$_prefixWedding/${pkWId}/category';
const _prefixWeddingNote = '$_prefixWedding/${pkWId}/note';
const _prefixWeddingTips = '$_prefixWedding/${pkWId}/useful-information';

// Auth API
const epLogin = '$_prefixAppAuth/login';
const epSignUp = '$_prefixAppAuth/signup';
const epSocialLogin = '$_prefixAppAuth/social-login';
const epSocialSignUp = '$_prefixAppAuth/social-signup';
const epVerifyCode = '$_prefixAppAuth/verify-user';
const epResendCode = '$_prefixAppAuth/verify-user/resend';
const epValidateCode = '$_prefixAppAuth/validate-otp';
const epForgotPassword = '$_prefixAppAuth/forgot-password';
const epResetPassword = '$_prefixAppAuth/reset-password';

// Profile API
const epProfile = '$_prefixUserProfile/me';
const epProfileUpdate = '$_prefixUserProfile';
const epLogout = '$_prefixUserProfile/logout';
const epChangePassword = '$_prefixUserProfile/change-password';
const epFeedback = '$_prefixUserProfile/feedback';
const epFeatureRequest = '$_prefixUserProfile/feature-request';
const epFaqs = '$_prefixApiApp/faq';

// Tickets API
const epCreateTicket = '$_prefixUserContactUs/create';
const epTickets = '$_prefixUserContactUs';

// Table API
const epTables = '$_prefixWeddingGuest/table';
const epTableCreate = '$_prefixWeddingGuest/table/create';
const epTableUpdate = '$_prefixWeddingGuest/table/{${pkId}}';

// Menu API
const epMenus = '$_prefixWeddingGuest/menu';
const epMenuCreate = '$_prefixWeddingGuest/menu/create';
const epMenuUpdate = '$_prefixWeddingGuest/menu/{${pkId}}';

// Event API
const epEvents = '$_prefixWeddingGuest/event';
const epEventCreate = '$_prefixWeddingGuest/event/create';
const epEventUpdate = '$_prefixWeddingGuest/event/{${pkId}}';

// Relationship API
const epRelationships = '$_prefixWeddingGuest/relationship';
const epRelationshipCreate = '$_prefixWeddingGuest/relationship/create';
const epRelationshipUpdate = '$_prefixWeddingGuest/relationship/{${pkId}}';

// Accommodation API
const epAccommodations = '$_prefixWeddingGuest/accommodation';
const epAccommodationCreate = '$_prefixWeddingGuest/accommodation/create';
const epAccommodationUpdate = '$_prefixWeddingGuest/accommodation/{${pkId}}';

// Tag API
const epTags = '$_prefixWedding/${pkWId}/tag';
const epTagCreate = '$_prefixWedding/${pkWId}/tag/create';
const epTagUpdate = '$_prefixWedding/${pkWId}/tag/{${pkId}}';

// Guest API
const epGuests = '$_prefixWeddingGuest';
const epGuestCreate = '$_prefixWeddingGuest/create';
const epGuestDetails = '$_prefixWeddingGuest/{${pkId}}';
const epGuestAnalytics = '$_prefixWeddingGuest/analytics';
const epGuestMove = '$_prefixWeddingGuest/move';
const epGuestDelete = '$_prefixWeddingGuest/delete';
const epGuestSearch = '$_prefixWeddingGuest/search';
const epGuestsReset = '$_prefixWeddingGuest/delete-all';
const epGuestsGifts = '$_prefixWeddingGuest/gift';

// Checklist API
const epChecklists = '$_prefixWeddingChecklist';
const epCreateChecklist = '$_prefixWeddingChecklist/create';
const epChecklistDetails = '$_prefixWeddingChecklist/{${pkId}}';
const epChecklistAnalytics = '$_prefixWeddingChecklist/analytics';
const epChecklistMove = '$_prefixWeddingChecklist/move';
const epChecklistDelete = '$_prefixWeddingChecklist/delete';
const epChecklistSearch = '$_prefixWeddingChecklist/search';

// Budget api
const epBudgets = '$_prefixWeddingBudget';
const epCreateExpense = '$_prefixWeddingBudget/create';
const epBudgetDetails = '$_prefixWeddingBudget/{${pkId}}';
const epBudgetAnalytics = '$_prefixWeddingBudget/analytics';
const epBudgetMove = '$_prefixWeddingBudget/move';
const epBudgetDelete = '$_prefixWeddingBudget/delete';
const epBudgetSearch = '$_prefixWeddingBudget/search';

// Supplier api
const epSuppliers = '$_prefixWeddingSupplier';
const epCreateSupplier = '$_prefixWeddingSupplier/create';
const epSupplierDetails = '$_prefixWeddingSupplier/{${pkId}}';
const epSupplierAnalytics = '$_prefixWeddingSupplier/analytics';
const epSupplierMove = '$_prefixWeddingSupplier/move';
const epSupplierDelete = '$_prefixWeddingSupplier/delete';
const epSupplierSearch = '$_prefixWeddingSupplier/search';

// Timetable API
const epTimetableTemplates = '$_prefixWeddingTimetable/template';
const epTimetables = '$_prefixWeddingTimetable';
const epCreateTimetable = '$_prefixWeddingTimetable/create';
const epTimetableDetails = '$_prefixWeddingTimetable/{${pkId}}';

// Countdown API
const epCountdowns = '$_prefixWeddingCountdown';
const epCreateCountdown = '$_prefixWeddingCountdown/create';
const epCountdownDetails = '$_prefixWeddingCountdown/{${pkId}}';

// Category API
const epCategories = '$_prefixWeddingCategory';
const epCategoriesCreate = '$_prefixWeddingCategory/create';
const epCategoriesUpdate = '$_prefixWeddingCategory/{${pkId}}';

// Wedding API
const epWeddings = '$_prefixWedding';
const epWeddingCreate = '$_prefixWedding/create';
const epWeddingDetails = '$_prefixWedding/${pkWId}';
const epWeddingUsers = '$_prefixWedding/${pkWId}/users';
const epWeddingQuestions = '$_prefixQuestionaries';

// Common API
const epGuestAttachment = '$_prefixWedding/${pkWId}/attachment';
const epExport = '$_prefixWedding/${pkWId}/{${pkSegment}}/export';
const epCounts = '$_prefixWedding/${pkWId}/{${pkSegment}}/count';
const epStaticPage = '$_prefixApiApp/static-pages/{${pkSegment}}/';
const epGallery = '$_prefixWedding/${pkWId}/gallery';

// Home API
const epHomes = '$_prefixWeddingHome';

// Note API
const epNotes = '$_prefixWeddingNote';
const epNoteCreate = '$_prefixWeddingNote/create';
const epNoteDetails = '$_prefixWeddingNote/{${pkId}}';

// Blog API
const epBlogs = '$_prefixBlog';
const epBlogDetails = '$_prefixBlog/{${pkId}}';

// Useful Information API
const epUsefulInformation = '$_prefixWeddingTips';
const epUsefulInformationDetails = '$_prefixWeddingTips/{${pkId}}';
const epTipsFavourite = '$_prefixWeddingTips/{${pkId}}';

// Subscription API
const epSubscription = '$_prefixSubscription';
