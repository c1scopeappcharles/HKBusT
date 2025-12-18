class UserModel {
  final int id;
  final String name;
  final String email;
  final String avatar;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
  });

  // Fake data factory
  factory UserModel.fake(int id) {
    final names = ['Alice', 'Bob', 'Charlie', 'Diana', 'Ethan'];
    final domains = ['gmail.com', 'outlook.com', 'yahoo.com'];
    return UserModel(
      id: id,
      name: names[id % names.length],
      email: '${names[id % names.length].toLowerCase()}@${domains[id % domains.length]}',
      avatar: 'https://i.pravatar.cc/150?img=$id',
    );
  }
}