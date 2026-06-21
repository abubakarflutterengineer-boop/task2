class RegisterController {
  String? validateEmail(String? value) {
    final email = value?.trim();

    if (email == null || email.isEmpty) {
      return "Email is required";
    }

    final emailRegex =
        RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(email)) {
      return "Enter a valid email";
    }

    return null;
  }
  String? validatePassword(String? value) {
    final password = value?.trim();

    if (password == null || password.isEmpty) {
      return "Password is required";
    }

    if (password.length < 6) {
      return "Min 6 characters required";
    }

    // Optional strength check
    if (!RegExp(r'[A-Za-z]').hasMatch(password) ||
        !RegExp(r'[0-9]').hasMatch(password)) {
      return "Use letters and numbers";
    }

    return null;
  }
  String? validateName(String? value) {
    final name = value?.trim();

    if (name == null || name.isEmpty) {
      return "Name is required";
    }

    if (name.length < 2) {
      return "Name too short";
    }

    return null;
  }
  String? validatePhone(String? value) {
    final phone = value?.trim();

    if (phone == null || phone.isEmpty) {
      return "Phone is required";
    }
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');

    if (!phoneRegex.hasMatch(phone)) {
      return "Enter valid phone number";
    }

    return null;
  }

  String? validateConfirmPassword(
      String? value,
      String password,
  ) {
    final confirmPassword = value?.trim();

    if (confirmPassword == null || confirmPassword.isEmpty) {
      return "Confirm password required";
    }

    if (confirmPassword != password) {
      return "Passwords do not match";
    }

    return null;
  }
}