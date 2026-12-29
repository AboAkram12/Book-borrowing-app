import 'package:material_ui/material_ui.dart';

class BookDetails extends StatelessWidget {

  const BookDetails({super.key, required this.book});

  final Map<String, dynamic> book;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xFFEEE6FF),

      appBar: AppBar( title:
      
        Text("Library"),
        titleTextStyle: TextStyle(

          color: Color(0xFF1C134C),
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),

        

        actions: [

          Image.asset('images/picture2.png' , width: 45, height: 37,),
        ],

        backgroundColor: const Color(0xFFDCCBFA),

      ),

      body: SingleChildScrollView(
      
      child: Padding(
        
        padding: EdgeInsetsGeometry.all(20), 
      
      child:  Column(

        crossAxisAlignment: CrossAxisAlignment.center,
        

        children: [

          Center(

          child:  Image.asset(
          book['image'],
          width: 220,
          height: 300,
          fit: BoxFit.cover,
          ), 
        ),

        SizedBox(

          height: 16,
        ),

        Text(

          book['title'],
          style: TextStyle(

            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(

          height: 8,
        ),

        Text(

          book['author'],
          style: TextStyle(

            fontSize: 18,
            color: Colors.grey,
          ),
        ),

        SizedBox(

          height: 8,
        ),

        Text(

          book['category'],
          style: TextStyle(

            fontSize: 16,
            color: Color(0xFF6E3FE3),
          ),
        ),

        SizedBox(

          height: 8,
        ),

        Text(

          book['description'] ?? "No description available.",
          style: TextStyle(

          fontSize: 16,
          height: 1.5,
          color: Colors.black87,
        ),
        ),

        ],
      ),
      ),
      )

      
    );
  }
}