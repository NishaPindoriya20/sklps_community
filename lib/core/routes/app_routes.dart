import 'package:flutter/material.dart';
import '../services/session_manager.dart';
import '../../screens/auth/auth_screen.dart';
import '../../screens/auth/number_verify_screen.dart';
import '../../screens/auth/registration_form_screen.dart';
import '../../screens/committees/committees_screen.dart';
import '../../screens/directory/add_business_screen.dart';
import '../../screens/directory/business_directory_screen.dart';
import '../../screens/global/global_chapter_details_screen.dart';
import '../../screens/global/global_chapter_model.dart';
import '../../screens/global/global_committees_screen.dart';
import '../../screens/home/daily_updates_list_screen.dart';
import '../../screens/home/event_details_screen.dart';
import '../../screens/home/events_list_screen.dart';
import '../../screens/home/news_details_screen.dart';
import '../../screens/home/news_list_screen.dart';
import '../../screens/home/photo_gallery_list_screen.dart';
import '../../screens/jobs/job_details_screen.dart';
import '../../screens/jobs/jobs_screen.dart';
import '../../screens/jobs/post_job_screen.dart';
import '../../screens/jobs/samaj_job_model.dart';
import '../../screens/magazines/magazine_reader_screen.dart';
import '../../screens/magazines/magazines_screen.dart';
import '../../screens/main_shell/main_navigation_screen.dart';
import '../../screens/media/video_gallery_screen.dart';
import '../../screens/profile/about_samaj_screen.dart';
import '../../screens/profile/contact_us_screen.dart';
import '../../screens/profile/edit_profile_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/profile/social_media_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/welcome/welcome_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String initial = '/';
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String auth = '/auth';
  static const String signIn = '/sign-in';
  static const String registrationForm = '/registration-form';
  static const String numberVerify = '/number-verify';
  static const String home = '/home';
  static const String businessDirectory = '/business-directory';
  static const String jobs = '/jobs';
  static const String jobDetails = '/job-details';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String aboutSamaj = '/about-samaj';
  static const String socialMedia = '/social-media';
  static const String contactUs = '/contact-us';
  static const String committees = '/committees';
  static const String globalCommittees = '/global-committees';
  static const String globalChapterDetails = '/global-chapter-details';
  static const String videos = '/videos';
  static const String magazines = '/magazines';
  static const String eventDetails = '/event-details';
  static const String newsDetails = '/news-details';
  static const String magazineReader = '/magazine-reader';
  static const String addBusiness = '/add-business';
  static const String postJob = '/post-job';
  static const String dailyUpdates = '/daily-updates';
  static const String eventsList = '/events-list';
  static const String newsList = '/news-list';
  static const String photoGallery = '/photo-gallery';
  static const String albumViewer = '/album-viewer';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case initial:
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case welcome:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());

      case signIn:
        return MaterialPageRoute(builder: (_) => const AuthScreen(initialTabIndex: 0, isExistingUserOnly: true));

      case auth:
        final initialTab = settings.arguments as int? ?? 0;
        final isExisting = initialTab == 0;
        return MaterialPageRoute(
          builder: (_) => AuthScreen(
            initialTabIndex: initialTab,
            isExistingUserOnly: isExisting,
          ),
        );

      case registrationForm:
        return MaterialPageRoute(builder: (_) => const RegistrationFormScreen());

      case numberVerify:
        String? mobile;
        String? name;
        bool isLogin = false;
        Map<String, dynamic>? regData;
        if (settings.arguments is String) {
          mobile = settings.arguments as String;
        } else if (settings.arguments is Map) {
          final map = settings.arguments as Map<String, dynamic>;
          mobile = map['mobile'] as String?;
          name = map['name'] as String?;
          isLogin = map['isLogin'] as bool? ?? false;
          regData = map['registrationData'] as Map<String, dynamic>?;
        }
        return MaterialPageRoute(
          builder: (_) => NumberVerifyScreen(initialMobile: mobile, userName: name, isLoginFlow: isLogin, registrationData: regData),
        );

      case home:
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());

      case businessDirectory:
        return MaterialPageRoute(builder: (_) => const BusinessDirectoryScreen(showBackButton: true));

      case jobs:
        return MaterialPageRoute(builder: (_) => const JobsScreen(showBackButton: true));

      case jobDetails:
        final job = settings.arguments as SamajJob;
        return MaterialPageRoute(builder: (_) => JobDetailsScreen(job: job));

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case editProfile:
        final initialData = (settings.arguments as Map<String, String>?) ?? {};
        return MaterialPageRoute(builder: (_) => EditProfileScreen(initialData: initialData));

      case aboutSamaj:
        return MaterialPageRoute(builder: (_) => const AboutSamajScreen(showBackButton: true));

      case socialMedia:
        return MaterialPageRoute(builder: (_) => const SocialMediaScreen(showBackButton: true));

      case contactUs:
        return MaterialPageRoute(builder: (_) => const ContactUsScreen(showBackButton: true));

      case committees:
        return MaterialPageRoute(builder: (_) => const CommitteesScreen(showBackButton: true));

      case globalCommittees:
        return MaterialPageRoute(builder: (_) => const GlobalCommitteesScreen(showBackButton: true));

      case globalChapterDetails:
        final chapter = settings.arguments as GlobalChapter;
        return MaterialPageRoute(builder: (_) => GlobalChapterDetailsScreen(chapter: chapter));

      case videos:
        return MaterialPageRoute(builder: (_) => const VideoGalleryScreen(showBackButton: true));

      case magazines:
        return MaterialPageRoute(builder: (_) => const MagazinesScreen(showBackButton: true));

      case eventDetails:
        final event = settings.arguments as SamajEventItem;
        return MaterialPageRoute(builder: (_) => EventDetailsScreen(event: event));

      case newsDetails:
        SamajNewsArticle article;
        if (settings.arguments is SamajNewsArticle) {
          article = settings.arguments as SamajNewsArticle;
        } else if (settings.arguments is Map) {
          final map = settings.arguments as Map<String, dynamic>;
          article = SamajNewsArticle(
            id: map['id']?.toString() ?? 'news-custom',
            category: map['category']?.toString() ?? 'GENERAL',
            date: map['date']?.toString() ?? 'Recent',
            readTime: map['readTime']?.toString() ?? '3 min read',
            title: map['title']?.toString() ?? 'Samaj News',
            description: map['description']?.toString() ?? '',
            imageUrl: map['imageUrl']?.toString() ?? 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=800&q=80',
            author: map['author']?.toString() ?? 'SKLPS Media Cell',
            authorRole: map['authorRole']?.toString() ?? 'Editorial Committee',
            paragraphs: (map['paragraphs'] as List?)?.cast<String>() ?? [map['description']?.toString() ?? ''],
            keyHighlights: (map['keyHighlights'] as List?)?.cast<String>() ?? [],
          );
        } else {
          article = SamajNewsArticle.defaultArticles.first;
        }
        return MaterialPageRoute(builder: (_) => NewsDetailsScreen(article: article));

      case magazineReader:
        final mag = settings.arguments as MagazineItem;
        return MaterialPageRoute(builder: (_) => MagazineReaderScreen(magazine: mag));

      case addBusiness:
        return MaterialPageRoute(builder: (_) => const AddBusinessScreen());

      case postJob:
        return MaterialPageRoute(builder: (_) => const PostJobScreen());

      case dailyUpdates:
        return MaterialPageRoute(builder: (_) => const DailyUpdatesListScreen());

      case eventsList:
        return MaterialPageRoute(builder: (_) => const EventsListScreen());

      case newsList:
        return MaterialPageRoute(builder: (_) => const NewsListScreen());

      case photoGallery:
        return MaterialPageRoute(builder: (_) => const PhotoGalleryListScreen());

      case albumViewer:
        final album = settings.arguments as SamajPhotoAlbum;
        return MaterialPageRoute(builder: (_) => AlbumPageViewScreen(album: album));

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Coming Soon')),
            body: Center(child: Text('Screen ${settings.name} under construction')),
          ),
        );
    }
  }
}
