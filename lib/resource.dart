/// Data model for a single campus resource.
///
/// The [id] field is plain display data (not a Flutter widget Key).
class Resource {
  final String id;
  final String title;
  final String description;
  final double rating;

  const Resource({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
  });
}

/// Built-in list of campus resources shown in the Resources section.
const List<Resource> campusResources = [
  Resource(
    id: 'RES-001',
    title: 'Library',
    description:
        'Quiet study spaces, academic books, digital journals, and research '
        'assistance for all students.',
    rating: 4.8,
  ),
  Resource(
    id: 'RES-002',
    title: 'Computer Laboratory',
    description:
        'Workstations equipped with development tools, high-speed internet, '
        'and printing access for coursework and lab sessions.',
    rating: 4.6,
  ),
  Resource(
    id: 'RES-003',
    title: 'Student Services',
    description:
        'Enrollment support, academic advising, student ID processing, and '
        'campus welfare assistance.',
    rating: 4.5,
  ),
  Resource(
    id: 'RES-004',
    title: 'Campus Clinic',
    description:
        'First aid, routine health consultations, and medical clearance '
        'support for students and staff.',
    rating: 4.7,
  ),
];
