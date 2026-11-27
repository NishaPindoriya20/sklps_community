import 'package:flutter/material.dart';

class ChapterMember {
  final String name;
  final String designation;
  final String city;
  final String phone;
  final String email;
  final String avatarUrl;

  const ChapterMember({
    required this.name,
    required this.designation,
    required this.city,
    required this.phone,
    required this.email,
    required this.avatarUrl,
  });
}

class ChapterCommunity {
  final String id;
  final String name;
  final String gujaratiName;
  final String categoryTag;
  final String centerCity;
  final String estYear;
  final String websiteUrl;
  final String description;
  final int memberCount;
  final int meetingsPerYear;
  final int initiativesCount;
  final IconData icon;
  final ChapterMember president;
  final List<ChapterMember> officeBearers;
  final Map<String, List<ChapterMember>> executiveGroups;

  const ChapterCommunity({
    required this.id,
    required this.name,
    required this.gujaratiName,
    required this.categoryTag,
    required this.centerCity,
    required this.estYear,
    this.websiteUrl = '',
    required this.description,
    required this.memberCount,
    this.meetingsPerYear = 12,
    this.initiativesCount = 8,
    required this.icon,
    required this.president,
    required this.officeBearers,
    this.executiveGroups = const {},
  });
}

class GlobalChapter {
  final String id;
  final String countryCode;
  final String countryName;
  final String region;
  final String citiesSummary;
  final int members;
  final int foundedYear;
  final int cityCount;
  final String email;
  final String phone;
  final String address;
  final String websiteUrl;
  final ChapterMember president;
  final List<ChapterMember> committeeMembers;
  final List<ChapterCommunity> communities;

  const GlobalChapter({
    required this.id,
    required this.countryCode,
    required this.countryName,
    required this.region,
    required this.citiesSummary,
    required this.members,
    required this.foundedYear,
    required this.cityCount,
    required this.email,
    required this.phone,
    required this.address,
    this.websiteUrl = '',
    required this.president,
    required this.committeeMembers,
    this.communities = const [],
  });

  List<ChapterCommunity> get effectiveCommunities {
    if (communities.isNotEmpty) return communities;
    return [
      ChapterCommunity(
        id: '${id}_main',
        name: '$countryName Central Committee',
        gujaratiName: 'શ્રી કચ્છી લેવા પટેલ સમાજ - $countryName',
        categoryTag: 'Apex Samaj Body',
        centerCity: citiesSummary.split('·').first.trim(),
        estYear: 'Est. $foundedYear',
        websiteUrl: websiteUrl,
        description:
            'Central representative body and community management committee for the $countryName chapter.',
        memberCount: members,
        icon: Icons.account_balance_rounded,
        president: president,
        officeBearers: committeeMembers,
      ),
    ];
  }
}

class GlobalData {
  GlobalData._();

  static const List<GlobalChapter> chapters = [
    // ==================== 1. UNITED STATES ====================
    GlobalChapter(
      id: 'us',
      countryCode: 'US',
      countryName: 'United States',
      region: 'Americas',
      citiesSummary: 'New Jersey · Houston · Chicago',
      members: 1840,
      foundedYear: 1986,
      cityCount: 3,
      email: 'usa@shreesamaj.org',
      phone: '+1 732 555 0142',
      address: '1120 Route 27, Edison, NJ 08817',
      websiteUrl: 'https://www.sklpsusa.org',
      president: ChapterMember(
        name: 'Dr. Mukesh Patel',
        designation: 'National President',
        city: 'Edison, NJ',
        phone: '+1 732 555 0142',
        email: 'mukesh.patel@shreesamaj.org',
        avatarUrl:
            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
      ),
      committeeMembers: [
        ChapterMember(
          name: 'Sejal Shah',
          designation: 'Vice President',
          city: 'Houston, TX',
          phone: '+1 713 555 0198',
          email: 'sejal@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Amit Desai',
          designation: 'General Secretary',
          city: 'Chicago, IL',
          phone: '+1 312 555 0167',
          email: 'amit@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Hiral Mehta',
          designation: 'Treasurer',
          city: 'Edison, NJ',
          phone: '+1 732 555 0188',
          email: 'hiral@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      communities: [
        // Community 1: National Board
        ChapterCommunity(
          id: 'us_national',
          name: 'SKLPS North America - National Board',
          gujaratiName: 'શ્રી કચ્છી લેવા પટેલ સમાજ - યુએસએ',
          categoryTag: 'Apex National Body',
          centerCity: 'Edison, NJ',
          estYear: 'Est. 1986',
          websiteUrl: 'https://www.sklpsusa.org',
          description:
              'Apex governing body uniting 20+ regional mandals across North America. Organizes biennial national conventions, youth summits, matrimonial events, and cultural preservation initiatives.',
          memberCount: 1840,
          meetingsPerYear: 12,
          initiativesCount: 16,
          icon: Icons.account_balance_rounded,
          president: ChapterMember(
            name: 'Dr. Mukesh Patel',
            designation: 'National President',
            city: 'Edison, NJ',
            phone: '+1 732 555 0142',
            email: 'mukesh.patel@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Sejal Shah',
              designation: 'Vice President',
              city: 'Houston, TX',
              phone: '+1 713 555 0198',
              email: 'sejal@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Amit Desai',
              designation: 'General Secretary',
              city: 'Chicago, IL',
              phone: '+1 312 555 0167',
              email: 'amit@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Hiral Mehta',
              designation: 'Treasurer',
              city: 'Edison, NJ',
              phone: '+1 732 555 0188',
              email: 'hiral@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
            ),
          ],
          executiveGroups: {
            'REGIONAL CHAPTER DIRECTORS': [
              ChapterMember(
                name: 'Kirit Patel',
                designation: 'Texas Regional Director',
                city: 'Dallas, TX',
                phone: '+1 214 555 0177',
                email: 'kirit.patel@sklpsusa.org',
                avatarUrl:
                    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
              ),
              ChapterMember(
                name: 'Jignesh Halai',
                designation: 'West Coast Director',
                city: 'San Jose, CA',
                phone: '+1 408 555 0192',
                email: 'jignesh.halai@sklpsusa.org',
                avatarUrl:
                    'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
              ),
            ],
            'EDUCATION & IMMIGRATION CELL': [
              ChapterMember(
                name: 'Anjali Varsani',
                designation: 'Student Career Mentorship Lead',
                city: 'Edison, NJ',
                phone: '+1 732 555 0134',
                email: 'anjali@sklpsusa.org',
                avatarUrl:
                    'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
              ),
            ],
          },
        ),

        // Community 2: Youth & Professional Network
        ChapterCommunity(
          id: 'us_youth',
          name: 'SKLPS USA Youth & Professional Network',
          gujaratiName: 'કચ્છી લેવા પટેલ યુવા અને પ્રોફેશનલ ફોરમ',
          categoryTag: 'Youth & Professionals',
          centerCity: 'Dallas, TX & San Jose, CA',
          estYear: 'Est. 2005',
          websiteUrl: 'https://www.sklpsusa.org/youth',
          description:
              'Empowering the next generation of Kutchi leaders, tech entrepreneurs, medical practitioners, and college students through networking mixers and annual national sports tournaments.',
          memberCount: 650,
          meetingsPerYear: 10,
          initiativesCount: 12,
          icon: Icons.groups_rounded,
          president: ChapterMember(
            name: 'Rohan Pokar',
            designation: 'Youth President',
            city: 'Dallas, TX',
            phone: '+1 214 555 0148',
            email: 'rohan.pokar@sklpsusa.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Pooja Hirani',
              designation: 'Vice President (Youth)',
              city: 'Chicago, IL',
              phone: '+1 312 555 0184',
              email: 'pooja.hirani@sklpsusa.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Kunal Senghani',
              designation: 'Youth General Secretary',
              city: 'Jersey City, NJ',
              phone: '+1 201 555 0165',
              email: 'kunal.senghani@sklpsusa.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
            ),
          ],
          executiveGroups: {
            'SPORTS & ATHLETICS': [
              ChapterMember(
                name: 'Chirag Vekaria',
                designation: 'National Cricket Coordinator',
                city: 'Houston, TX',
                phone: '+1 713 555 0122',
                email: 'chirag@sklpsusa.org',
                avatarUrl:
                    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
              ),
            ],
          },
        ),

        // Community 3: Tri-State Eastern Region
        ChapterCommunity(
          id: 'us_tri_state',
          name: 'SKLPS Eastern Region (Tri-State Samaj)',
          gujaratiName: 'પૂર્વ વિભાગીય સમાજ (NJ · NY · PA)',
          categoryTag: 'Regional Community Center',
          centerCity: 'Edison & Jersey City, NJ',
          estYear: 'Est. 1990',
          websiteUrl: 'https://www.sklpsusa.org/eastern',
          description:
              'Hosting the grand 9-night Navratri Mahotsav in New Jersey, Gujarati language Sunday schools, senior citizens welfare programs, and family summer picnics.',
          memberCount: 820,
          meetingsPerYear: 8,
          initiativesCount: 10,
          icon: Icons.location_city_rounded,
          president: ChapterMember(
            name: 'Bharatbhai Hirani',
            designation: 'Regional Chairman',
            city: 'Edison, NJ',
            phone: '+1 732 555 0199',
            email: 'bharat.hirani@sklpsusa.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Nita Patel',
              designation: 'Cultural Secretary',
              city: 'Parsippany, NJ',
              phone: '+1 973 555 0155',
              email: 'nita.patel@sklpsusa.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Pravin Raghwani',
              designation: 'Community Trustee',
              city: 'Long Island, NY',
              phone: '+1 516 555 0133',
              email: 'pravin.raghwani@sklpsusa.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),
      ],
    ),

    // ==================== 2. UNITED KINGDOM ====================
    GlobalChapter(
      id: 'gb',
      countryCode: 'GB',
      countryName: 'United Kingdom',
      region: 'Europe',
      citiesSummary: 'London · Leicester · Birmingham',
      members: 960,
      foundedYear: 1974,
      cityCount: 3,
      email: 'uk@shreesamaj.org',
      phone: '+44 20 7946 0912',
      address: 'West End Road, Northolt, Middlesex UB5 6RE',
      websiteUrl: 'https://www.sklpc.com',
      president: ChapterMember(
        name: 'Pravinbhai Velji Patel',
        designation: 'President',
        city: 'London',
        phone: '+44 20 7946 0912',
        email: 'pravin@sklpc.com',
        avatarUrl:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
      ),
      committeeMembers: [
        ChapterMember(
          name: 'Dipak Shah',
          designation: 'Vice President',
          city: 'Leicester',
          phone: '+44 116 496 0123',
          email: 'dipak@sklpc.com',
          avatarUrl:
              'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Binaben Patel',
          designation: 'General Secretary',
          city: 'London',
          phone: '+44 20 7946 0555',
          email: 'bina@sklpc.com',
          avatarUrl:
              'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Sanjay Mehta',
          designation: 'Treasurer',
          city: 'Birmingham',
          phone: '+44 121 496 0888',
          email: 'sanjay@sklpc.com',
          avatarUrl:
              'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      communities: [
        // Community 1: Central Samaj (Northolt Complex)
        ChapterCommunity(
          id: 'uk_central',
          name: 'Shree Kutch Leva Patel Community (UK) - Central Body',
          gujaratiName: 'શ્રી કચ્છ લેવા પટેલ કોમ્યુનિટી - યુકે (નોર્થોલ્ટ)',
          categoryTag: 'Apex UK Community Body',
          centerCity: 'Northolt, Middlesex',
          estYear: 'Est. 1974',
          websiteUrl: 'https://www.sklpc.com',
          description:
              'The flagship Kutchi community complex in Europe spanning India Gardens, Northolt. Operates community sports grounds, function banquets, elderly day centers, and religious cultural celebrations.',
          memberCount: 960,
          meetingsPerYear: 12,
          initiativesCount: 18,
          icon: Icons.account_balance_rounded,
          president: ChapterMember(
            name: 'Pravinbhai Velji Patel',
            designation: 'President',
            city: 'London',
            phone: '+44 20 7946 0912',
            email: 'pravin@sklpc.com',
            avatarUrl:
                'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Dipak Shah',
              designation: 'Vice President',
              city: 'Leicester',
              phone: '+44 116 496 0123',
              email: 'dipak@sklpc.com',
              avatarUrl:
                  'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Binaben Patel',
              designation: 'General Secretary',
              city: 'London',
              phone: '+44 20 7946 0555',
              email: 'bina@sklpc.com',
              avatarUrl:
                  'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Sanjay Mehta',
              designation: 'Treasurer',
              city: 'Birmingham',
              phone: '+44 121 496 0888',
              email: 'sanjay@sklpc.com',
              avatarUrl:
                  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
            ),
          ],
          executiveGroups: {
            'INDIA GARDENS TRUSTEES': [
              ChapterMember(
                name: 'Mavjibhai Jadwani',
                designation: 'Senior Trustee',
                city: 'London',
                phone: '+44 20 7946 0221',
                email: 'mavji@sklpc.com',
                avatarUrl:
                    'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
              ),
              ChapterMember(
                name: 'Ramjibhai Halai',
                designation: 'Estates & Infrastructure Lead',
                city: 'Harrow',
                phone: '+44 20 7946 0334',
                email: 'ramji@sklpc.com',
                avatarUrl:
                    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
              ),
            ],
          },
        ),

        // Community 2: Youth & Sports Wing
        ChapterCommunity(
          id: 'uk_youth',
          name: 'SKLPC (UK) Youth & Sports Wing',
          gujaratiName: 'એસ.કે.એલ.પી.સી. યુવક મંડળ અને સ્પોર્ટ્સ',
          categoryTag: 'Youth Movement',
          centerCity: 'Northolt & Wembley, London',
          estYear: 'Est. 1982',
          websiteUrl: 'https://www.sklpc.com/sports',
          description:
              'Organizes the renowned SKLPC Cricket Club, UK Kutchi Premier League, annual youth summits, university mentoring, badminton leagues, and charity marathons.',
          memberCount: 450,
          meetingsPerYear: 12,
          initiativesCount: 14,
          icon: Icons.sports_cricket_rounded,
          president: ChapterMember(
            name: 'Bhavesh Halai',
            designation: 'Youth Chairman',
            city: 'Wembley, London',
            phone: '+44 20 7946 0771',
            email: 'bhavesh.halai@sklpc.com',
            avatarUrl:
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Hitesh Varsani',
              designation: 'Sports Director',
              city: 'Harrow, London',
              phone: '+44 20 7946 0882',
              email: 'hitesh.varsani@sklpc.com',
              avatarUrl:
                  'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Kavita Pindoriya',
              designation: 'Youth Secretary',
              city: 'Stanmore',
              phone: '+44 20 7946 0443',
              email: 'kavita.pindoriya@sklpc.com',
              avatarUrl:
                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),

        // Community 3: Mahila Mandal
        ChapterCommunity(
          id: 'uk_mahila',
          name: 'SKLPC (UK) Mahila Mandal',
          gujaratiName: 'મહિલા મંડળ - યુકે',
          categoryTag: 'Women’s Wing',
          centerCity: 'Northolt & Leicester',
          estYear: 'Est. 1988',
          websiteUrl: 'https://www.sklpc.com/mahila',
          description:
              'Promotes traditional Kutchi handicrafts, culinary festivals, women health seminars, and compassionate support for elder care and convalescence.',
          memberCount: 380,
          meetingsPerYear: 8,
          initiativesCount: 10,
          icon: Icons.diversity_1_rounded,
          president: ChapterMember(
            name: 'Pushpaben Pindoriya',
            designation: 'President, Mahila Mandal',
            city: 'London',
            phone: '+44 20 7946 0662',
            email: 'pushpa.pindoriya@sklpc.com',
            avatarUrl:
                'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Dhanlaxmiben Halai',
              designation: 'Secretary, Mahila Mandal',
              city: 'Leicester',
              phone: '+44 116 496 0332',
              email: 'dhanlaxmi@sklpc.com',
              avatarUrl:
                  'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),
      ],
    ),

    // ==================== 3. KENYA ====================
    GlobalChapter(
      id: 'ke',
      countryCode: 'KE',
      countryName: 'Kenya',
      region: 'Africa',
      citiesSummary: 'Nairobi · Mombasa',
      members: 480,
      foundedYear: 1968,
      cityCount: 2,
      email: 'kenya@shreesamaj.org',
      phone: '+254 20 234 5678',
      address: 'Parklands Road, PO Box 43210, Nairobi, Kenya',
      websiteUrl: 'https://www.patelsamajnbi.org',
      president: ChapterMember(
        name: 'Ramesh V. Patel',
        designation: 'President',
        city: 'Nairobi',
        phone: '+254 20 234 5678',
        email: 'ramesh.k@shreesamaj.org',
        avatarUrl:
            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
      ),
      committeeMembers: [
        ChapterMember(
          name: 'Kiran Shah',
          designation: 'Vice President',
          city: 'Mombasa',
          phone: '+254 41 234 9876',
          email: 'kiran@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Naresh Patel',
          designation: 'General Secretary',
          city: 'Nairobi',
          phone: '+254 20 234 1122',
          email: 'naresh@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      communities: [
        // Community 1: Nairobi Central Samaj
        ChapterCommunity(
          id: 'ke_nairobi',
          name: 'Shree Kutchi Leva Patel Samaj - Nairobi',
          gujaratiName: 'શ્રી કચ્છી લેવા પટેલ સમાજ - નૈરોબી',
          categoryTag: 'Apex East Africa Body',
          centerCity: 'Parklands, Nairobi',
          estYear: 'Est. 1968',
          websiteUrl: 'https://www.patelsamajnbi.org',
          description:
              'The historic epicenter of Kutchis in East Africa. Operates Olympic sports complex, community hall, medical charity dispensaries, and student scholarships.',
          memberCount: 480,
          meetingsPerYear: 12,
          initiativesCount: 15,
          icon: Icons.account_balance_rounded,
          president: ChapterMember(
            name: 'Ramesh V. Patel',
            designation: 'President',
            city: 'Nairobi',
            phone: '+254 20 234 5678',
            email: 'ramesh.k@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Kiran Shah',
              designation: 'Vice President',
              city: 'Mombasa',
              phone: '+254 41 234 9876',
              email: 'kiran@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Naresh Patel',
              designation: 'General Secretary',
              city: 'Nairobi',
              phone: '+254 20 234 1122',
              email: 'naresh@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),

        // Community 2: Nairobi Yuvak Mandal
        ChapterCommunity(
          id: 'ke_yuvak',
          name: 'SKLPS Nairobi Yuvak Mandal',
          gujaratiName: 'કચ્છી લેવા પટેલ યુવક મંડળ - નૈરોબી',
          categoryTag: 'Youth Movement',
          centerCity: 'Nairobi',
          estYear: 'Est. 1973',
          websiteUrl: 'https://www.patelsamajnbi.org/youth',
          description:
              'Coordinates the annual East Africa Kutchi Cricket Tournament, marathon team training, blood donation camps, and circulation of the Sandesh magazine across Africa.',
          memberCount: 220,
          meetingsPerYear: 10,
          initiativesCount: 11,
          icon: Icons.groups_rounded,
          president: ChapterMember(
            name: 'Nilesh Varsani',
            designation: 'Youth Pramukh',
            city: 'Nairobi',
            phone: '+254 20 234 3344',
            email: 'nilesh.varsani@patelsamajnbi.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Jaydeep Halai',
              designation: 'Youth Secretary',
              city: 'Nairobi',
              phone: '+254 20 234 5566',
              email: 'jaydeep@patelsamajnbi.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),

        // Community 3: Mombasa Coastal Chapter
        ChapterCommunity(
          id: 'ke_mombasa',
          name: 'SKLPS Mombasa Coastal Chapter',
          gujaratiName: 'મોમ્બાસા કોસ્ટલ સમાજ મંડળ',
          categoryTag: 'Regional Coastal Body',
          centerCity: 'Mombasa Island',
          estYear: 'Est. 1976',
          description:
              'Serving the coastal merchant and logistical Kutchi families in Mombasa with community gatherings, cultural festivals, and business support.',
          memberCount: 160,
          meetingsPerYear: 6,
          initiativesCount: 7,
          icon: Icons.location_city_rounded,
          president: ChapterMember(
            name: 'Dilipbhai Halai',
            designation: 'Coastal Chapter Head',
            city: 'Mombasa',
            phone: '+254 41 234 5511',
            email: 'dilip.halai@patelsamajnbi.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Kishore Pindoriya',
              designation: 'Joint Secretary',
              city: 'Mombasa',
              phone: '+254 41 234 6622',
              email: 'kishore@patelsamajnbi.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),
      ],
    ),

    // ==================== 4. AUSTRALIA ====================
    GlobalChapter(
      id: 'au',
      countryCode: 'AU',
      countryName: 'Australia',
      region: 'Asia Pacific',
      citiesSummary: 'Sydney · Melbourne',
      members: 610,
      foundedYear: 2004,
      cityCount: 2,
      email: 'aus@shreesamaj.org',
      phone: '+61 2 9876 5432',
      address: '18 Parramatta Rd, Sydney, NSW 2150',
      websiteUrl: 'https://www.sklpc.org.au',
      president: ChapterMember(
        name: 'Vipul Patel',
        designation: 'President',
        city: 'Sydney, NSW',
        phone: '+61 2 9876 5432',
        email: 'vipul@shreesamaj.org',
        avatarUrl:
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
      ),
      committeeMembers: [
        ChapterMember(
          name: 'Hetal Shah',
          designation: 'Vice President',
          city: 'Melbourne, VIC',
          phone: '+61 3 9555 4321',
          email: 'hetal@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Chetan Desai',
          designation: 'Secretary',
          city: 'Brisbane, QLD',
          phone: '+61 7 3555 8765',
          email: 'chetan@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      communities: [
        // Community 1: National Executive
        ChapterCommunity(
          id: 'au_central',
          name: 'SKLPC Australia - National Executive Committee',
          gujaratiName: 'શ્રી કચ્છી લેવા પટેલ સમાજ - ઑસ્ટ્રેલિયા',
          categoryTag: 'Apex National Body',
          centerCity: 'Sydney & Melbourne',
          estYear: 'Est. 2004',
          websiteUrl: 'https://www.sklpc.org.au',
          description:
              'Uniting Kutchi families across New South Wales, Victoria, and Queensland. Preserving Kutchi language, religious festivals, and community solidarity in Australia.',
          memberCount: 610,
          meetingsPerYear: 8,
          initiativesCount: 9,
          icon: Icons.account_balance_rounded,
          president: ChapterMember(
            name: 'Vipul Patel',
            designation: 'President',
            city: 'Sydney, NSW',
            phone: '+61 2 9876 5432',
            email: 'vipul@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Hetal Shah',
              designation: 'Vice President',
              city: 'Melbourne, VIC',
              phone: '+61 3 9555 4321',
              email: 'hetal@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Chetan Desai',
              designation: 'Secretary',
              city: 'Brisbane, QLD',
              phone: '+61 7 3555 8765',
              email: 'chetan@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),

        // Community 2: Youth & Culture Wing
        ChapterCommunity(
          id: 'au_youth',
          name: 'SKLPC Australia Youth & Culture Wing',
          gujaratiName: 'યુવા અને સંસ્કૃતિ વિંગ - ઑસ્ટ્રેલિયા',
          categoryTag: 'Youth & Cultural Wing',
          centerCity: 'Melbourne & Sydney',
          estYear: 'Est. 2012',
          description:
              'Organizes interstate Kutchi cricket tournaments, newcomer student orientation programs, and Diwali galas.',
          memberCount: 240,
          meetingsPerYear: 6,
          initiativesCount: 8,
          icon: Icons.sports_cricket_rounded,
          president: ChapterMember(
            name: 'Parth Senghani',
            designation: 'Youth Convenor',
            city: 'Melbourne, VIC',
            phone: '+61 3 9555 7711',
            email: 'parth@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Riddhi Pindoriya',
              designation: 'Cultural Secretary',
              city: 'Sydney, NSW',
              phone: '+61 2 9876 8822',
              email: 'riddhi@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),
      ],
    ),

    // ==================== 5. CANADA ====================
    GlobalChapter(
      id: 'ca',
      countryCode: 'CA',
      countryName: 'Canada',
      region: 'Americas',
      citiesSummary: 'Toronto · Vancouver',
      members: 720,
      foundedYear: 1992,
      cityCount: 2,
      email: 'canada@shreesamaj.org',
      phone: '+1 416 555 0189',
      address: '250 Westway Ave, Toronto, ON M5V 2H1',
      websiteUrl: 'https://www.sklpscanada.org',
      president: ChapterMember(
        name: 'Rajesh Patel',
        designation: 'President',
        city: 'Toronto, ON',
        phone: '+1 416 555 0189',
        email: 'rajesh@shreesamaj.org',
        avatarUrl:
            'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
      ),
      committeeMembers: [
        ChapterMember(
          name: 'Neela Shah',
          designation: 'Vice President',
          city: 'Vancouver, BC',
          phone: '+1 604 555 0144',
          email: 'neela@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Manoj Desai',
          designation: 'Secretary',
          city: 'Calgary, AB',
          phone: '+1 403 555 0199',
          email: 'manoj@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      communities: [
        // Community 1: Central Association
        ChapterCommunity(
          id: 'ca_main',
          name: 'SKLPS Canada Central Association',
          gujaratiName: 'શ્રી કચ્છી લેવા પટેલ સમાજ - કેનેડા',
          categoryTag: 'Apex Canadian Samaj',
          centerCity: 'Toronto & Mississauga, ON',
          estYear: 'Est. 1992',
          websiteUrl: 'https://www.sklpscanada.org',
          description:
              'Apex representative body in Canada. Organizes annual Garba, community picnics, senior citizen meets, and winter sports gatherings.',
          memberCount: 720,
          meetingsPerYear: 10,
          initiativesCount: 11,
          icon: Icons.account_balance_rounded,
          president: ChapterMember(
            name: 'Rajesh Patel',
            designation: 'President',
            city: 'Toronto, ON',
            phone: '+1 416 555 0189',
            email: 'rajesh@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Neela Shah',
              designation: 'Vice President',
              city: 'Vancouver, BC',
              phone: '+1 604 555 0144',
              email: 'neela@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Manoj Desai',
              designation: 'Secretary',
              city: 'Calgary, AB',
              phone: '+1 403 555 0199',
              email: 'manoj@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),

        // Community 2: Youth & Settlement
        ChapterCommunity(
          id: 'ca_youth',
          name: 'SKLPS Canada Youth & Settlement Cell',
          gujaratiName: 'યુવા અને સેટલમેન્ટ સેલ',
          categoryTag: 'Youth & Newcomer Support',
          centerCity: 'Toronto & Calgary',
          estYear: 'Est. 2014',
          description:
              'Guiding newly arriving students and families from Kutch with housing, resume reviews, career mentoring, and community assimilation.',
          memberCount: 260,
          meetingsPerYear: 8,
          initiativesCount: 9,
          icon: Icons.groups_rounded,
          president: ChapterMember(
            name: 'Akash Pindoriya',
            designation: 'Youth & Settlement Lead',
            city: 'Mississauga, ON',
            phone: '+1 416 555 0122',
            email: 'akash@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Bhavna Vekaria',
              designation: 'Mentorship Coordinator',
              city: 'Calgary, AB',
              phone: '+1 403 555 0177',
              email: 'bhavna@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),
      ],
    ),

    // ==================== 6. UAE ====================
    GlobalChapter(
      id: 'ae',
      countryCode: 'AE',
      countryName: 'UAE',
      region: 'Middle East',
      citiesSummary: 'Dubai · Abu Dhabi',
      members: 540,
      foundedYear: 1998,
      cityCount: 2,
      email: 'uae@shreesamaj.org',
      phone: '+971 4 355 6789',
      address: 'Al Karama Community Center, Dubai, UAE',
      websiteUrl: 'https://www.sklpsuae.org',
      president: ChapterMember(
        name: 'Harish Patel',
        designation: 'President',
        city: 'Dubai',
        phone: '+971 4 355 6789',
        email: 'harish@shreesamaj.org',
        avatarUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
      ),
      committeeMembers: [
        ChapterMember(
          name: 'Jayesh Shah',
          designation: 'Vice President',
          city: 'Abu Dhabi',
          phone: '+971 2 455 1234',
          email: 'jayesh@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
        ),
        ChapterMember(
          name: 'Paresh Desai',
          designation: 'Secretary',
          city: 'Sharjah',
          phone: '+971 6 555 9876',
          email: 'paresh@shreesamaj.org',
          avatarUrl:
              'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      communities: [
        // Community 1: UAE Managing Committee
        ChapterCommunity(
          id: 'ae_managing',
          name: 'SKLPS UAE Managing Committee',
          gujaratiName: 'શ્રી કચ્છી લેવા પટેલ સમાજ - યુ.એ.ઈ.',
          categoryTag: 'Apex Gulf Body',
          centerCity: 'Karama, Dubai & Abu Dhabi',
          estYear: 'Est. 1998',
          websiteUrl: 'https://www.sklpsuae.org',
          description:
              'Representing thousands of Kutchi families and entrepreneurs across Dubai, Abu Dhabi, and Sharjah. Coordinates community festivals, trade networking, and welfare.',
          memberCount: 540,
          meetingsPerYear: 10,
          initiativesCount: 12,
          icon: Icons.account_balance_rounded,
          president: ChapterMember(
            name: 'Harish Patel',
            designation: 'President',
            city: 'Dubai',
            phone: '+971 4 355 6789',
            email: 'harish@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Jayesh Shah',
              designation: 'Vice President',
              city: 'Abu Dhabi',
              phone: '+971 2 455 1234',
              email: 'jayesh@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
            ),
            ChapterMember(
              name: 'Paresh Desai',
              designation: 'Secretary',
              city: 'Sharjah',
              phone: '+971 6 555 9876',
              email: 'paresh@shreesamaj.org',
              avatarUrl:
                  'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),

        // Community 2: Youth & Business Forum
        ChapterCommunity(
          id: 'ae_youth',
          name: 'SKLPS Gulf Youth & Business Forum',
          gujaratiName: 'યુવા અને બિઝનેસ ફોરમ - ગલ્ફ',
          categoryTag: 'Business & Youth Wing',
          centerCity: 'Dubai, UAE',
          estYear: 'Est. 2011',
          description:
              'Fostering trade partnerships, young professional networking, job assistance for newcomers from Kutch, and indoor sports tournaments.',
          memberCount: 210,
          meetingsPerYear: 6,
          initiativesCount: 7,
          icon: Icons.business_center_rounded,
          president: ChapterMember(
            name: 'Kunal Halai',
            designation: 'Forum Convener',
            city: 'Dubai',
            phone: '+971 4 355 4422',
            email: 'kunal.halai@shreesamaj.org',
            avatarUrl:
                'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
          ),
          officeBearers: [
            ChapterMember(
              name: 'Hardik Pindoriya',
              designation: 'Business Networking Lead',
              city: 'Dubai',
              phone: '+971 4 355 8811',
              email: 'hardik@shreesamaj.org',
              avatarUrl:
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
            ),
          ],
        ),
      ],
    ),
  ];
}
