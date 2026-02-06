/// Holds all signup data collected across the multi-step flow.
class SignupData {
  String role;       // 'mentee' | 'mentor'
  String email;
  String password;
  String name;
  String birthYear;
  String birthMonth;
  String birthDay;
  String gender;     // 'male' | 'female'

  SignupData({
    this.role = '',
    this.email = '',
    this.password = '',
    this.name = '',
    this.birthYear = '',
    this.birthMonth = '',
    this.birthDay = '',
    this.gender = '',
  });

  Map<String, dynamic> toMap() => {
    'email': email,
    'password': password,
    'name': name,
    'birth_date': '$birthYear-${birthMonth.padLeft(2, '0')}-${birthDay.padLeft(2, '0')}',
    'gender': gender.toUpperCase(),   // MALE / FEMALE
    'role': role.toUpperCase(),       // MENTEE / MENTOR
  };
}