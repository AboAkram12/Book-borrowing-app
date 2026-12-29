
import 'package:material_ui/material_ui.dart';
import 'package:my_app/home.dart';
import 'package:my_app/l10n/app_localizations.dart';
import 'package:my_app/create_account.dart';
import 'login.dart';

class CreateAccountState extends State<CreateAccount> {
  
  bool isPasswordHidden = true;
  bool isPasswordHidden2 = true;
  String password = "";

  final GlobalKey<FormState> formState = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      supportedLocales: AppLocalizations.supportedLocales,

      localizationsDelegates:
          AppLocalizations.localizationsDelegates,

      locale: const Locale('en'),

      home: Builder(

        builder: (context) {

          return Scaffold(

            body: Stack(

              children: [

                Positioned(

                  top: 20,
                  right: 20,

                  child: Transform.rotate (

                    angle: 0.5,

                    child: Container(

                  width: 250,
                  height: 30,
                  
                  decoration: BoxDecoration(

                    gradient: LinearGradient(
                      
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors:  [

                        Color(0xFFdfcefd),
                        Color(0xFFc9d0fc),
                        Color(0xFFb1d2fd),
                        Color(0xFFa9d3fd),
                        Color(0xFF93c9fc),
                      ]
                      ),

                      borderRadius: BorderRadius.circular(10),
                  ),

                  
                ), 
                  ),
                  
                  ),
                  

                
            
                Container(

                  padding: EdgeInsets.all(15),

                  child: Form(
                    key: formState,
                  
                  child: SingleChildScrollView(
                    
                    child:  Column(

                            crossAxisAlignment: CrossAxisAlignment.center,
                            

                            children: [

                              Image.asset(

                                "images/picture2.png",
                                height: 280,
                                width: 195,
                                ),

                              Text("Create Account" , style: TextStyle(

                                color: const Color(0xFF1C134C),
                                fontWeight: FontWeight.bold,
                                fontSize: 35

                              ),),

                              Text("welcome to our library" , style: TextStyle(

                                color: Color(0xFF1C134C),
                                fontWeight: FontWeight.w400,
                                fontSize: 15,

                              ),),

                              SizedBox(

                                height: 40,
                              ),

                              TextFormField(

                                keyboardType: TextInputType.text,

                                decoration: InputDecoration(

                                  border: OutlineInputBorder(

                                    
                                    borderRadius: BorderRadius.all(Radius.circular(20)),

                                  ),

                                  focusedBorder: OutlineInputBorder(

                                    borderSide: BorderSide( color: Color(0xFFD8D2F0) , width: 2),
                                    borderRadius: BorderRadius.all(Radius.circular(20)),

                                  ),

                                  hintText: "First Name",
                                  hintStyle: TextStyle(

                                    color: Color(0xFF77738F),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20,
                                  ),

                                  prefixIcon: Icon(Icons.person , size: 34,),
                                  prefixIconColor: Color(0xFF6E3FE3),
                                  
                                  
                                ),

                                validator: (value) {

                                  if (value == null || value.isEmpty) {

                                    return "Please enter your first name";
                                  } else if (value.trim().length < 3) {

                                    return "Name is too short";
                                  }

                                  return null;
                                } ,
                              ),

                              SizedBox(

                                height: 20,
                              ),

                              TextFormField(

                                keyboardType: TextInputType.text,

                                decoration: InputDecoration(

                                  border: OutlineInputBorder(

                                    
                                    borderRadius: BorderRadius.all(Radius.circular(20)),

                                  ),

                                  focusedBorder: OutlineInputBorder(

                                    borderSide: BorderSide( color: Color(0xFFD8D2F0) , width: 2),
                                    borderRadius: BorderRadius.all(Radius.circular(20)),

                                  ),

                                  hintText: "Second Name",
                                  hintStyle: TextStyle(

                                    color: Color(0xFF77738F),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20,
                                  ),

                                  prefixIcon: Icon(Icons.person , size: 34,),
                                  prefixIconColor: Color(0xFF6E3FE3),
                                  
                                  
                                ),

                                validator: (value) {

                                  if (value == null || value.isEmpty) {

                                    return "Please enter your second name";
                                  } else if (value.trim().length < 3) {

                                    return "Second Name is too short";
                                  }

                                  return null;
                                } ,
                              ),


                              SizedBox(

                                height: 20,
                              ),

                              TextFormField(

                                keyboardType: TextInputType.number,

                                decoration: InputDecoration(

                                  border: OutlineInputBorder(

                                    borderRadius: BorderRadius.all(Radius.circular(20))
                                  ),

                                  focusedBorder: OutlineInputBorder(

                                    borderSide: BorderSide( color: Color(0xFFD8D2F0) , width: 2),
                                    borderRadius: BorderRadius.all(Radius.circular(20))
                                  ),

                                  hintText: "Phone Number",
                                  hintStyle: TextStyle(

                                    color: Color(0xFF77738F),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20,
                                  ),

                                  prefixIcon: Icon(Icons.phone , size: 34,),
                                  prefixIconColor: Color(0xFF6E3FE3),

                                  
                                ),

                                validator: (value) {


                                  if (value == null || value.isEmpty) {

                                    return "Please enter your number";
                                    
                                  }else if (!RegExp(r'^[0-9]+$').hasMatch(value)) {

                                    return "Phone number must contain digits only";
                                  }else if (value.length < 10) {

                                    return "phone number can't be less than 10 numbers";
                                  } else if (value.length > 10) {

                                    return "phone number can't be bigger than 10 numbers";
                                  }

                                  return null;
                                },
                              ),

                              SizedBox(

                                height: 20,
                              ),

                              TextFormField(

                                keyboardType: TextInputType.text,
                                obscureText: isPasswordHidden,

                                decoration: InputDecoration(

                                  border: OutlineInputBorder(

                                    borderRadius: BorderRadius.all(Radius.circular(20))
                                  ),

                                  focusedBorder: OutlineInputBorder(

                                    borderSide: BorderSide( color: Color(0xFFD8D2F0) , width: 2),
                                    borderRadius: BorderRadius.all(Radius.circular(20))
                                  ),

                                  hintText: "Password",
                                  hintStyle: TextStyle(

                                    color: Color(0xFF77738F),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20,
                                  ),

                                  prefixIcon: Icon(Icons.lock_rounded , size: 34),
                                  prefixIconColor: Color(0xFF6E3FE3),

                                  suffixIcon: IconButton(
                                    
                                    onPressed: () {
                                      setState(() {
                                        
                                        isPasswordHidden = !isPasswordHidden;
                                      });
                                    },
                                    icon: Icon(

                                      isPasswordHidden?  Icons.visibility_off : Icons.visibility,
                                      size: 34,
                                      color:  isPasswordHidden? Colors.grey : Color(0xFF4f2fd1),
                                    ),
                                    ),
                                  


                                ),

                                onChanged: (value) {
                                  
                                  password = value;
                                },

                                validator: (value) {
                                  
                                  if (value == null || value.isEmpty) {

                                    return "Password is required";
                                  } else if (value.length < 8) {

                                    return "Password must be at least 8 characters long";
                                  }else if (value.length > 16) {

                                    return "Password must not exceed 16 characters";
                                  }else if (!RegExp(r'[A-Z]').hasMatch(value)) {

                                    return "Password must have one capital letter at least";
                                  }else if (!RegExp(r'[a-z]').hasMatch(value)) {

                                    return "Password must have one small letter at least";
                                  }else if (!RegExp(r'[0-9]').hasMatch(value)) {

                                    return "Password must have one number at least";
                                  }else if (!RegExp(r'[^a-zA-Z0-9\s]').hasMatch(value)) {

                                    return "Password must have one special character at least";
                                  }
                                  return null;
                                },
                              ),

                              SizedBox(

                                height: 20,
                              ),

                              TextFormField(

                                keyboardType: TextInputType.text,
                                obscureText: isPasswordHidden2,

                                decoration: InputDecoration(

                                  border: OutlineInputBorder(

                                    borderRadius: BorderRadius.all(Radius.circular(20))
                                  ),

                                  focusedBorder: OutlineInputBorder(

                                    borderSide: BorderSide( color: Color(0xFFD8D2F0) , width: 2),
                                    borderRadius: BorderRadius.all(Radius.circular(20))
                                  ),

                                  hintText: "Confirm Password",
                                  hintStyle: TextStyle(

                                    color: Color(0xFF77738F),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20,
                                  ),

                                  prefixIcon: Icon(Icons.lock_rounded , size: 34),
                                  prefixIconColor: Color(0xFF6E3FE3),

                                  suffixIcon: IconButton(
                                    
                                    onPressed: () {
                                      
                                      setState(() {
                                        
                                        isPasswordHidden2 = !isPasswordHidden2;
                                      });
                                    },
                                    icon: Icon(
                                      
                                      isPasswordHidden2? Icons.visibility_off : Icons.visibility,
                                      size: 34,
                                      color: isPasswordHidden2? Colors.grey : Color(0xFF4f2fd1),
                                    )
                                    
                                    )

                                ),

                                validator: (value) {
                                  
                                  if (value == null || value.isEmpty) {

                                    return "Please confirm your password";
                                  }else if (value != password) {

                                    return "Passwords do not match";
                                  }
                                  return null;
                                },
                              ),

                              SizedBox(

                                height: 20,
                              ),

                              Container(

                                decoration: BoxDecoration(

                                  gradient: LinearGradient(

                                    begin: Alignment.bottomLeft,
                                    end: Alignment.topRight,
                                    colors: [

                                      Color(0xFF4b35e6),
                                      Color(0xFF8140e5),
                                      Color(0xFF9b45e6),
                                      Color(0xFFc158ea),
                                      Color(0xFFdb65ee),
                                      Color(0xFFfe85f8),
                                    ]
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(20)),
                                ),

                                child:  MaterialButton(

                                  color: Colors.transparent,

                                  height: 57,
                                  minWidth: double.infinity,
                                  
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
                                  
                                  onPressed: () {
                                    
                                    if (formState.currentState!.validate()) {

                                      Navigator.pushReplacement(
                                        
                                        context,
                                        MaterialPageRoute(
                                          
                                          builder: (context) => Home()
                                          ),
                                        
                                        );
                                    }
                                  },

                                  child: Text(
                                    "Create Account",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(

                                      color: Colors.white,
                                      fontSize: 21,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    
                                    ),
                                ),

                                
                              ),

                              SizedBox(

                                height: 20,
                              ),

                              Row(

                                children: [

                                  Expanded(

                                    child: Divider(

                                      color: Colors.grey,
                                      thickness: 2,
                                    ),
                                    
                                  ),

                                  SizedBox(

                                    width: 8,
                                  ),

                                  Text("OR" , style: TextStyle(

                                    color: const Color.fromARGB(255, 117, 117, 117),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),),

                                  SizedBox(

                                    width: 8,
                                  ),

                                  Expanded(

                                    child: Divider(

                                      color: Colors.grey,
                                      thickness: 2,
                                    ),
                                  )
                                ],
                              ),

                              Row(

                                mainAxisAlignment: MainAxisAlignment.center,

                                children: [

                                  Text("Already have an account?" , style: TextStyle(

                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),),

                                  SizedBox(

                                    width: 5,
                                  ),

                                  GestureDetector(

                                    onTap: () {
                                      
                                      Navigator.push(

                                        context,
                                        MaterialPageRoute(
                                          
                                          builder: (context) => const Login(),
                                          )
                                        
                                        );
                                    },

                                    child: Text("Login" , style: TextStyle(

                                      color: Color(0xFF7654C8),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),),
                                  )
                                ],
                              )

                            ],

                          ),
                  ),
                  ),
                ),
              ]
            )
          );
        },
      ),
    );
  }
}
