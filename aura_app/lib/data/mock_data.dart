import '../models/place.dart';
import '../models/event.dart';
import '../models/journey.dart';
import '../models/user_profile.dart';
import '../models/group.dart';
import '../models/post.dart';

/// Mock data for the Aura app - replace with real API calls in production
class MockData {
  MockData._();

  // ─── SAFE SPACES / GUIDE ─────────────────────────────────────────
  static const List<Place> safeSpaces = [
    Place(
      id: '1',
      name: 'Queer & Black Collective - London',
      description: 'A vibrant community space celebrating queer Black culture through art, workshops, and social gatherings.',
      imageUrl: 'https://images.unsplash.com/photo-1577717903315-1691ae25ab3f?w=400',
      category: 'Community Center',
      latitude: 51.5074,
      longitude: -0.1278,
      address: '42 Brixton Road',
      city: 'London',
      rating: 4.5,
      reviewCount: 128,
      distance: '0.3 mi',
      tags: ['Community', 'Art', 'Workshops'],
    ),
    Place(
      id: '2',
      name: 'Unity Cafe',
      description: 'Inclusive coffee house and community hub serving specialty drinks and hosting weekly open mic nights.',
      imageUrl: 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=400',
      category: 'Cafe',
      latitude: 51.5094,
      longitude: -0.1340,
      address: '18 Soho Square',
      city: 'London',
      rating: 4.3,
      reviewCount: 95,
      distance: '0.5 mi',
      tags: ['Cafe', 'Open Mic', 'Community'],
    ),
    Place(
      id: '3',
      name: 'Prism Bookstore',
      description: 'Independent bookshop specializing in LGBTQ+ and Black literature, hosting author readings and book clubs.',
      imageUrl: 'https://images.unsplash.com/photo-1526243741027-444d633d7365?w=400',
      category: 'Bookstore',
      latitude: 51.5155,
      longitude: -0.1419,
      address: '7 Marchmont Street',
      city: 'London',
      rating: 4.7,
      reviewCount: 64,
      distance: '0.8 mi',
      tags: ['Books', 'Literature', 'Events'],
    ),
    Place(
      id: '4',
      name: 'Rainbow Health Center',
      description: 'LGBTQ+-affirming healthcare clinic providing culturally competent medical services.',
      imageUrl: 'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=400',
      category: 'Healthcare',
      latitude: 51.5200,
      longitude: -0.1300,
      address: '95 Camden High Street',
      city: 'London',
      rating: 4.8,
      reviewCount: 210,
      distance: '1.2 mi',
      tags: ['Healthcare', 'Wellness'],
    ),
  ];

  // ─── EVENTS ──────────────────────────────────────────────────────
  static final List<Event> events = [
    Event(
      id: '1',
      title: 'BLK PRIDE Gala - Paris',
      description: 'An evening of celebration, art, and community at the annual Black Pride Gala in Paris.',
      imageUrl: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=400',
      startDate: DateTime(2026, 7, 15),
      endDate: DateTime(2026, 7, 15),
      location: 'Le Centquatre-Paris',
      city: 'Paris',
      category: 'Gala',
      organizer: 'BLK Pride Foundation',
    ),
    Event(
      id: '2',
      title: 'Afro-Queer Film Festival - NYC',
      description: 'Three days of powerful cinema showcasing stories from the African and Caribbean queer diaspora.',
      imageUrl: 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=400',
      startDate: DateTime(2026, 8, 2),
      endDate: DateTime(2026, 8, 5),
      location: 'Brooklyn Academy of Music',
      city: 'NYC',
      category: 'Film Festival',
      organizer: 'Afro-Queer Arts Collective',
    ),
    Event(
      id: '3',
      title: 'Soul Brunch & Connect - Berlin',
      description: 'A relaxed Sunday brunch bringing together the Black queer community in Berlin.',
      imageUrl: 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400',
      startDate: DateTime(2026, 9, 1),
      endDate: DateTime(2026, 9, 1),
      location: 'Schwuz Berlin',
      city: 'Berlin',
      category: 'Social',
      organizer: 'Soul Connect Berlin',
    ),
    Event(
      id: '4',
      title: 'Queer Art Exhibition - Lagos',
      description: 'A groundbreaking exhibition featuring works by queer African artists.',
      imageUrl: 'https://images.unsplash.com/photo-1531243269054-5ebf6f34081e?w=400',
      startDate: DateTime(2026, 10, 12),
      endDate: DateTime(2026, 10, 20),
      location: 'Nike Art Gallery',
      city: 'Lagos',
      category: 'Art',
      organizer: 'Queer Art Lagos',
    ),
  ];

  // ─── TRAVEL JOURNEYS ─────────────────────────────────────────────
  static const List<Journey> journeys = [
    Journey(
      id: '1',
      title: 'Accra: Queer Heritage Tour',
      subtitle: 'Accra Queer Heritage Tour',
      description: 'Accra Queer Heritage Tour - and rooted connections, discussion of elements and break stereotypes.',
      imageUrl: 'https://images.unsplash.com/photo-1523805009345-7448845a9e53?w=400',
      destination: 'Accra',
      country: 'Ghana',
      durationDays: 7,
      highlights: ['Cultural Heritage', 'Community Connect', 'Art & Music'],
      rating: 4.9,
    ),
    Journey(
      id: '2',
      title: 'Salvador de Bahia: Afro-Brazilian Magic',
      subtitle: 'Afro-Brazilian Culture',
      description: 'Salvador de Bahia: afro curated enceusamter coloren magis and afro-transition entrepreneurs.',
      imageUrl: 'https://images.unsplash.com/photo-1516306580123-e6e52b1b7b5f?w=400',
      destination: 'Salvador de Bahia',
      country: 'Brazil',
      durationDays: 10,
      highlights: ['Afro-Brazilian Culture', 'Carnival', 'Cuisine'],
      rating: 4.8,
    ),
    Journey(
      id: '3',
      title: 'Black Queer Cape Town',
      subtitle: 'Cape Town Experience',
      description: 'Black Queer Cape Town is a grant heenicanue myson wal Brazilian magic, and both salcider wire.',
      imageUrl: 'https://images.unsplash.com/photo-1580060839134-75a5edca2e99?w=400',
      destination: 'Cape Town',
      country: 'South Africa',
      durationDays: 8,
      highlights: ['Nature', 'Nightlife', 'Community'],
      rating: 4.7,
    ),
    Journey(
      id: '4',
      title: 'Marrakech: Queer Moroccan Escape',
      subtitle: 'Moroccan Adventure',
      description: 'Discover the hidden queer history of Marrakech through art, food, and local connections.',
      imageUrl: 'https://images.unsplash.com/photo-1539020140153-e479b8c22e70?w=400',
      destination: 'Marrakech',
      country: 'Morocco',
      durationDays: 6,
      highlights: ['History', 'Food', 'Art'],
      rating: 4.6,
    ),
  ];

  // ─── CONNECTIONS ──────────────────────────────────────────────────
  static const List<Connection> connections = [
    Connection(
      id: '1',
      name: 'Bercy\nChannecler',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      subtitle: 'Basic Info',
    ),
    Connection(
      id: '2',
      name: 'Manthe\nNale',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
      subtitle: 'Basic Info',
    ),
    Connection(
      id: '3',
      name: 'Drohe\nSciniss',
      avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
      subtitle: 'Basic Info',
    ),
    Connection(
      id: '4',
      name: 'Hare\nResi',
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
      subtitle: 'Basic Info',
    ),
  ];

  // ─── GROUPS ──────────────────────────────────────────────────────
  static const List<Group> groups = [
    Group(
      id: '1',
      name: 'LGBTQ+ Black\nProfessionals',
      imageUrl: 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=300',
      description: 'Network for Black LGBTQ+ professionals.',
      memberCount: 2450,
      category: 'Professional',
    ),
    Group(
      id: '2',
      name: 'Queer Travel\nBuddies',
      imageUrl: 'https://images.unsplash.com/photo-1530789253388-582c481c54b0?w=300',
      description: 'Find travel companions for queer-friendly adventures.',
      memberCount: 1890,
      category: 'Travel',
    ),
    Group(
      id: '3',
      name: 'Black Trans\nJoy',
      imageUrl: 'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=300',
      description: 'Celebrating Black trans excellence and community.',
      memberCount: 3200,
      category: 'Community',
    ),
  ];

  // ─── SOCIAL FEED POSTS ────────────────────────────────────────────
  static final List<Post> posts = [
    Post(
      id: '1',
      authorName: 'Janna Name',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
      content: "I don't save strength and transience I laid the best lives into the milto minoks ends comments... More more.",
      createdAt: DateTime.now().subtract(const Duration(minutes: 3)),
      likeCount: 24,
      commentCount: 8,
      shareCount: 3,
      isLiked: true,
    ),
    Post(
      id: '2',
      authorName: 'Jauna Name',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      content: 'What lily LGBTQ Sm and bringing you first',
      createdAt: DateTime.now().subtract(const Duration(minutes: 2)),
      likeCount: 15,
      commentCount: 4,
      shareCount: 1,
      isLiked: false,
    ),
    Post(
      id: '3',
      authorName: 'Alex Rivera',
      authorAvatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
      content: 'Just attended the most amazing community gathering. The energy was incredible and I met so many wonderful people. Our community is truly beautiful.',
      imageUrl: 'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=400',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      likeCount: 67,
      commentCount: 12,
      shareCount: 8,
      isLiked: false,
    ),
  ];

  // ─── CURRENT USER PROFILE ─────────────────────────────────────────
  static const UserProfile currentUser = UserProfile(
    id: 'me',
    displayName: 'Janis Name',
    handle: '@janis.name',
    avatarUrl: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=300',
    bio: 'Your Black LGBTQ+ community, it lives the whole community. Rewereorte he monitor ap bat the best eloto, havunq authore nae colso aul m-veritos and tres unit and bonortoul-ruw the...',
    location: 'London, UK',
    interests: ['Art', 'Travel', 'Community Building', 'Film'],
    connectionsCount: 342,
    groupsCount: 8,
    isVerified: true,
  );
}
