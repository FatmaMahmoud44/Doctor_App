abstract class SignInEvents{}

class LoginButton extends SignInEvents{
  final String email;
  final String password;

  LoginButton({required this.email, required this.password});



}