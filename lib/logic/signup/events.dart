abstract class SignUpEvents{}

class SignUpButton extends SignUpEvents{
 final String email;
 final String password;
 final String phone ;

  SignUpButton({required this.email, required this.password, required this.phone});



}