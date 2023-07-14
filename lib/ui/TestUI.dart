import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';

import '../support/utils/Validation.dart';

class TestUI extends StatelessWidget {
  const TestUI({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // home: MyFormView(),
      home: GridViewExample(),
    );
  }
}

class MyFormView extends StatefulWidget {
  const MyFormView({Key? key}) : super(key: key);

  @override
  State<MyFormView> createState() => _MyFormViewState();
}

class _MyFormViewState extends State<MyFormView> {
  final _formKey = GlobalKey<FormState>();

  FocusNode emailFocusNode = FocusNode();
  FocusNode phoneFocusNode = FocusNode();
  FocusNode usernameFocusNode = FocusNode();

  final emailTextController = TextEditingController();
  final phoneTextController = TextEditingController();
  final usernameTextController = TextEditingController();

  bool emailError = false;
  bool phoneError = false;
  bool userNameError = false;

  late Validation validation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    validation = Validation(false, "error");
  }

  @override
  Widget build(BuildContext context) {
    return getForm1();
  }

  Widget getForm() {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    focusNode: emailFocusNode,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Email",
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        if (emailFocusNode.hasFocus) {
                          _formKey.currentState!.validate();
                        }
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email cannot be empty';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    focusNode: phoneFocusNode,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Phone",
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        if (phoneFocusNode.hasFocus) {
                          _formKey.currentState!.validate();
                        }
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'phone number cannot be empty';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    focusNode: usernameFocusNode,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Username",
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        if (usernameFocusNode.hasFocus) {
                          _formKey.currentState!.validate();
                        }
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Username cannot be empty';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {}
                      },
                      child: const Text("Submit"))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getForm1() {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: emailTextController,
                focusNode: emailFocusNode,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Email",
                  errorMaxLines: 1,
                  errorText: emailError ? "Email error" : null,
                ),
                onChanged: (value) {
                  setState(() {
                    emailError = false;
                  });
                },
                onSubmitted: (value) {},
              ),
              const SizedBox(height: 16),
              TextField(
                controller: phoneTextController,
                focusNode: phoneFocusNode,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: "Phone",
                  errorText: phoneError ? "phone error" : null,
                ),
                onChanged: (value) {
                  setState(() {
                    phoneError = false;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: usernameTextController,
                focusNode: usernameFocusNode,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: "Username",
                  errorText: userNameError ? "userNameError error" : null,
                ),
                onChanged: (value) {
                  setState(() {
                    userNameError = false;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextButton(
                  onPressed: () {
                    validateInputFields();
                  },
                  child: const Text("Submit"))
            ],
          ),
        ),
      ),
    );
  }

  void validateInputFields() {
    /* validateEmail();
    validateMobileNumber();
    validateUsername();*/

    setState(() {
      // emailTextController.text.isEmpty ? emailError = true : emailError = false;
      emailError = !validateEmail();
      phoneError = !validatePhone();
      userNameError = !validateUsername();

      /*phoneTextController.text.isEmpty ? phoneError = true : phoneError = false;
      usernameTextController.text.isEmpty
          ? userNameError = true
          : userNameError = false;*/
    });
  }

  bool validateEmail() {
    return emailTextController.text.toString().isValidEmail;
  }

  bool validatePhone() {
    return phoneTextController.text.toString().isValidPhone;
  }

  bool validateUsername() {
    return usernameTextController.text.toString().isValidName;
  }

/*  Validation validateMobileNumber() {
    String mobileNumber = phoneTextController.text.toString();
    if (mobileNumber.length != 10) {
      return Validation(false, "Invalid mobile number");
    } else {
      return Validation(true, "Mobile number validate successfully");
    }
  }

  Validation validateUsername() {
    String userName = usernameTextController.text.toString();
    if (userName.isEmpty) {
      return Validation(false, "Invalid username");
    } else {
      return Validation(true, "username validate successfully");
    }
  }*/
}

//another test ui

class GridViewExample extends StatefulWidget {
  const GridViewExample({Key? key}) : super(key: key);

  @override
  State<GridViewExample> createState() => _GridViewExampleState();
}

class _GridViewExampleState extends State<GridViewExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: demoGrid(context),
        ),
      ),
    );
  }

  Widget demoGrid(BuildContext context) {
    List<Map> restaurArray = [
      {"name": "Bank Bank Bank Bank"},
      {"name": "Map"},
      {"name": "Calender Calender Calender Calender Calender "},
      {"name": "Contact Us"},
      {"name": "Forex"},
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.count(
        crossAxisSpacing: 1,
        mainAxisSpacing: 1,
        crossAxisCount: 4,
        childAspectRatio: MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height),
        children: List.generate(restaurArray.length, (index) {
          return Card(
            child: Expanded(
              child: Container(
                color: Palette.accentColor,
                child: Column(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/img_coop_logo.png",
                              width: 40,
                              height: 40,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      restaurArray[index]["name"].toString(),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
