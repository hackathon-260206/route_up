/// Mentor profile model
class MentorProfile {
  final String name;
  final String title;
  final String company;
  final List<String> skills;
  final double rating;
  final String badge; // e.g. '응답 빠름', '후기 4.9'
  final String actionLabel;
  final int matchPercent;

  const MentorProfile({
    required this.name,
    required this.title,
    required this.company,
    required this.skills,
    this.rating = 0,
    this.badge = '',
    this.actionLabel = '프로필 보기',
    this.matchPercent = 0,
  });
}

/// Mentee profile model
class MenteeProfile {
  final String name;
  final String subtitle;
  final String desc;
  final List<String> skills;
  final String growthLevel; // '상', '중상', '중'
  final String summary;

  const MenteeProfile({
    required this.name,
    required this.subtitle,
    required this.desc,
    required this.skills,
    this.growthLevel = '중',
    this.summary = '',
  });
}

// ═══════════════════════════════════════
// Dummy data
// ═══════════════════════════════════════

const List<MentorProfile> dummyMentors = [
  MentorProfile(
    name: '김선우',
    title: 'Frontend Chapter Lead',
    company: '컬러풀테크',
    skills: ['React', 'TypeScript', 'Next.js', 'Design System'],
    matchPercent: 92,
    badge: '응답 빠름',
    actionLabel: '멘토에게 질문하기',
  ),
  MentorProfile(
    name: '이나래',
    title: 'Senior UX Designer',
    company: '커머스 서비스',
    skills: ['UX 포트폴리오', '사용성 테스트'],
    rating: 4.9,
    badge: '후기 4.9',
    actionLabel: '프로필 보기',
  ),
  MentorProfile(
    name: '장도윤',
    title: 'Product Manager',
    company: 'B2B SaaS',
    skills: ['커리어 전략', '로드맵'],
    badge: '커리어 전환',
    actionLabel: '멘토링 신청',
  ),
  MentorProfile(
    name: '오다인',
    title: 'Creative Director',
    company: '에이전시',
    skills: ['연출', '브랜드 스토리'],
    badge: '프로필 향상',
    actionLabel: '위시리스트',
  ),
  MentorProfile(
    name: '한서윤',
    title: 'Career Coach',
    company: '프리랜서',
    skills: ['이직 전략', '포트폴리오 스토리'],
    badge: '주간 3명 제한',
    actionLabel: '세션 예약',
  ),
  MentorProfile(
    name: '유재민',
    title: 'Frontend Engineer',
    company: '핀테크 스타트업',
    skills: ['React', 'Next.js'],
    badge: '응답 빠름',
    actionLabel: '바로 문의',
  ),
  MentorProfile(
    name: '김지훈',
    title: 'Senior Frontend Engineer',
    company: '토스',
    skills: ['React', 'TypeScript', '프론트엔드 아키텍처', '코드 리뷰'],
    rating: 4.9,
    badge: '응답 빠름',
    actionLabel: '대화하기',
  ),
  MentorProfile(
    name: '박서윤',
    title: 'Data Scientist',
    company: '카카오',
    skills: ['Python', '데이터 분석', '머신러닝 기초', '직무 전환'],
    badge: '멘토링 48회',
    actionLabel: '일정 보기',
  ),
  MentorProfile(
    name: '최민서',
    title: 'Product Designer',
    company: '네이버',
    skills: ['포트폴리오 리뷰', '프로덕트 디자인', '케이스 스터디'],
    badge: '슬롯 2개 남음',
    actionLabel: '요청하기',
  ),
];

const List<MenteeProfile> dummyMentees = [
  MenteeProfile(
    name: '서OO',
    subtitle: '2년차 전환 준비',
    desc: '백엔드 전향 · 직무 이해도 높음',
    skills: ['Spring 기초 프로젝트 경험', 'CS 스터디 운영'],
    growthLevel: '상',
    summary: '대규모 트래픽을 고려한 주문/결제 서버 리팩토링 경험 중심의 포트폴리오를 준비 중입니다.',
  ),
  MenteeProfile(
    name: '김OO',
    subtitle: '부트캠프 수료 예정',
    desc: 'Spring + React 풀스택 지향',
    skills: ['학습 로그 꾸준', '코드 리뷰 적극적'],
    growthLevel: '중상',
  ),
  MenteeProfile(
    name: '이OO',
    subtitle: 'SI 경력 전환',
    desc: '도메인 설계 역량 강화 희망',
    skills: ['실무 경험 풍부', '리팩토링 멘토링 희망'],
    growthLevel: '중',
  ),
  MenteeProfile(
    name: '박OO',
    subtitle: '서비스 기획 출신',
    desc: '개발 관점 문제 정의 강점',
    skills: ['기획 + 개발 이해', '사용자 관점 피드백 요청'],
    growthLevel: '상',
  ),
  MenteeProfile(
    name: '최OO',
    subtitle: '스타트업 지원',
    desc: '프로덕트 전체 흐름 경험 희망',
    skills: ['사이드 프로젝트 다수', '협업 경험 풍부'],
    growthLevel: '중상',
  ),
  MenteeProfile(
    name: '이가은',
    subtitle: '취업 준비',
    desc: '서울대학교 컴퓨터공학부 · 4학년',
    skills: ['웹 서비스 개발', '인턴십 준비', '코딩 테스트'],
    growthLevel: '상',
    summary: '스타트업 프론트엔드 인턴 경험이 있는 멘토를 찾고 있습니다.',
  ),
];