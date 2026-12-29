import 'package:material_ui/material_ui.dart';
import 'package:my_app/create_account.dart';
import 'package:my_app/login.dart';

class LoginState extends State<Login> {

  bool isPasswordHidden = true;

  GlobalKey<FormState> formState = GlobalKey();

  @override
  Widget build(BuildContext context) {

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

                child: Column(

                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    Image.asset(

                      "images/picture2.png",
                      height: 280,
                      width: 195,
                    ),

                    Text("Welcome back!" , style: TextStyle(

                      color: const Color(0xFF1C134C),
                      fontWeight: FontWeight.bold,
                      fontSize: 35,

                    ),),

                    Text("Login to continue to our library" , style: TextStyle(

                      color: Color(0xFF1C134C),
                      fontWeight: FontWeight.w400,
                      fontSize: 15,

                    ),),

                    SizedBox(

                      height: 40,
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

                      validator: (value) {

                        if (value == null || value.isEmpty) {

                          return "Password is required";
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
                                      
                          if (formState.currentState!.validate()) {}
                        },

                        child: Text(
                          "Login",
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

                        Text("Don't have an account?" , style: TextStyle(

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
                                
                                builder: (context) => const CreateAccount()
                                
                                )
                              );
                          },
                        child:  Text("Create Account" , style: TextStyle(

                          color: Color(0xFF7654C8),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,

                                    
                        ),
                                  
                        )
                        )
                      ],
                    )


                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 20,
            left: 20,

            child: IconButton(
              
              onPressed: () {
                Navigator.pop(context);
              },
              
              icon: Icon(
                Icons.arrow_back,
                size: 30,
              ),
            ),
          ),

        ],
      ),
    );
  }
}