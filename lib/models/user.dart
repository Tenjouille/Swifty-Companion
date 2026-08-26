class Skill {
  final String name;
  final double level;

  Skill({required this.name, required this.level});

  double get percentage => (level - level.floor()) * 100;

  factory Skill.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as String;
    final level = (json['level'] as num).toDouble();

    return Skill(name: name, level: level);
  }
}

class ProjectEntry {
  final String name;
  final String status;
  final bool? validated;
  final int? finalMark;

  ProjectEntry({required this.name, required this.status, this.validated, this.finalMark});

  factory ProjectEntry.fromJson(Map<String, dynamic> json) {
    final String  name = json['project']['name'];
    final String  status = json['status'];
    final bool?   validated = json['validated?'];
    final int?    finalMark = json['final_mark'];

    return ProjectEntry(name: name, status: status, validated: validated, finalMark: finalMark);
  }
}

class User {
  final int id;
  final String login;
  final double? level;
  final int wallet;
  final int correctionPoint;
  final String imageUrl;     // image['versions']['medium'] par exemple
  final List<Skill> skills;
  final List<ProjectEntry> projects;

  User({
    required this.id,
    required this.login,
    required this.level,
    required this.wallet,
    required this.correctionPoint,
    required this.imageUrl,
    required this.skills,
    required this.projects
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final login = json['login'];
    final wallet = json['wallet'];
    final correctionPoint = json['correction_point'];

    final imageUrl = json['image']['link'];

    final cursusUsers = json['cursus_users'] as List;
    final currentCursus = cursusUsers.firstWhere(
      (c) => c['end_at'] == null,
      orElse: () => cursusUsers.last
    );
    final level = (currentCursus['level'] as num?)?.toDouble();
    
    final skillsJson = currentCursus['skills'] as List;
    final skills = skillsJson.map((s) => Skill.fromJson(s)).toList();

    final projectsJson = json['projects_users'] as List;
    final filteredProjects = projectsJson.where((p) => p['cursus_ids'].contains(currentCursus['cursus_id']));
    final projects = filteredProjects.map((p) => ProjectEntry.fromJson(p)).toList();

    return User(
      id: id,
      login: login,
      level: level,
      wallet: wallet,
      correctionPoint: correctionPoint,
      imageUrl: imageUrl,
      skills: skills,
      projects: projects
    );
  }
}
