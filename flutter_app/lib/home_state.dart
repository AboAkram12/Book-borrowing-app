
import 'package:material_ui/material_ui.dart';
import 'package:my_app/book_details.dart';
import 'package:my_app/home.dart';
import 'package:my_app/login.dart';

class HomeState extends State<Home>{

  final List<Map<String, dynamic>> newBooks = [
  {'title': 'Yesteryear',
  'author': 'Caro Claire Burke',
  'category': 'Fiction / Satire',
  'image': 'images/picture11.jpg',
  'description': 'A short description of the book goes here.',
  },

  {
  'title': 'The Swiss Agent',
  'author': 'Anna Pitoniak',
  'category': 'Thriller / Mystery',
  'image': 'images/picture22.jpg',
  },

  {
  'title': 'Between You a River',
  'author': 'Kimberly Garza',
  'category': 'Family Drama',
  'image': 'images/picture33.jpg',
  },

  {
  'title': 'Fabrications',
  'author': 'Zachary Mason',
  'category': 'Science Fiction',
  'image': 'images/picture55.jpg',
  },

  {
  'title': 'John of John',
  'author': 'Douglas Stuart',
  'category': 'Literary Fiction',
  'image': 'images/picture44.jpg',
  }, ];

  final List<Map<String, dynamic>> recommendedBooks= [
  {'title': 'James',
  'author': 'Percival Everett',
  'category': 'Historical Fiction',
  'image': 'images/picture66.jpg',
  },

  {
  'title': 'Orbital',
  'author': 'Samantha Harvey',
  'category': 'Science Fiction',
  'image': 'images/picture77.jpg',
  },

  {
  'title': 'The God of the Woods',
  'author': 'Liz Moore',
  'category': 'Mystery / Thriller',
  'image': 'images/picture88.jpg',
  },

  {
  'title': 'The Heaven & Earth Grocery Store',
  'author': 'James McBride',
  'category': 'Historical Fiction / Drama',
  'image': 'images/picture99.jpg',
  },

  {
  'title': 'The List of Suspicious Things',
  'author': 'Jennie Godfrey',
  'category': 'Mystery / Historical Fiction',
  'image': 'images/picture101.jpg',
  }, ];

  final List<Map<String, dynamic>> popularBooks = [
  {'title': 'The Da Vinci Code',
  'author': 'Dan Brown',
  'category': 'Mystery / Thriller',
  'image': 'images/picture102.jpg',
  },

  {
  'title': 'The Little Prince',
  'author': 'Antoine de Saint-Exupéry',
  'category': "Fantasy / Children's Fiction",
  'image': 'images/picture103.jpg',
  },

  {
  'title': 'The Hobbit',
  'author': 'J. R. R. Tolkien',
  'category': 'Fantasy / Adventure',
  'image': 'images/picture104.jpg',
  },

  {
  'title': 'Gone Girl',
  'author': 'Gillian Flynn',
  'category': 'Mystery / Psychological Thriller',
  'image': 'images/picture105.jpg',
  },

  {
  'title': 'Pride and Prejudice',
  'author': 'Jane Austen',
  'category': 'Romance / Classic Fiction',
  'image': 'images/picture106.jpg',
  }, ];



  final TextEditingController searchController = TextEditingController();

  String search = "";
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {

    final List<Map<String , dynamic>> allBooks = [

  ...newBooks,
  ...recommendedBooks,
  ...popularBooks,

  ];

  final filteredBooks = allBooks.where((book) {

      final matchesSearch = search.isEmpty ||
      book['title'].toLowerCase().contains(search.toLowerCase()) ||
      book['author'].toLowerCase().contains(search.toLowerCase());

      final matchesCategory =
      selectedCategory == "All" ||
      book['category'].toLowerCase().contains(selectedCategory.toLowerCase());

      return matchesSearch && matchesCategory;


  }).toList();

    return Scaffold(

      drawer: Drawer(

        child: Column(

          children: [

            DrawerHeader(

              decoration: BoxDecoration(

                color: Color(0xFFDCCBFA),
              ),

              child: Center(

                child: Icon(

                  Icons.account_circle,
                  size: 75,
                  color: Color(0xFF1C134C),
               ),
             ),
            ),

            ListTile(

              leading: Icon(

                Icons.logout,
                color: Color(0xFF1C134C),
              ),

              title: Text(

                "Log Out",
                style: TextStyle(

                  color: Color(0xFF1C134C),
                  fontSize: 17,
                ),
              ),

              onTap: () {

                Navigator.pushAndRemoveUntil(

                  context,
                  MaterialPageRoute(
                      
                    builder: (context) => Login(),
                  ),

                  (route) => false,
                );
                
              },
            ),

          ],
        ),
      ),

      

      appBar: AppBar(
        
        leading: Builder(
          
          builder: (context) => IconButton(
            
            icon: Icon(
              
              Icons.account_circle,
              size: 34,
              color: Color(0xFF1C134C),
            ),

            onPressed: () {
              
              Scaffold.of(context).openDrawer();
            },
            )
          ),
        
        
        title:
      

        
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
      
      child:  Column(

        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          SizedBox(

            height: 25,
          ),


          Padding(

            padding: const EdgeInsets.symmetric(horizontal: 15),

            child: SearchBar(

              controller: searchController,

              backgroundColor: WidgetStatePropertyAll<Color?> (

                const Color(0xFFDCCBFA)
              ),

              leading: Icon(
                
                Icons.search ,
                size: 34,
                color: Color(0xFF6E3FE3),
                ),

                hintText: "Search",
                hintStyle: WidgetStatePropertyAll<TextStyle>(

                  TextStyle(

                    color: Color(0xFF77738F),
                    fontWeight: FontWeight.w400,
                    fontSize: 20,
                  )

                ),

                trailing: [

                  Container(

                    decoration: BoxDecoration(

                      color: Color(0xFFE9DDF8),
                      shape: BoxShape.circle,

                    ),

                    child: IconButton(
                      
                      icon: Icon( Icons.close ,
                      size: 34,
                      color: Color(0xFF8A78A8),
                      ),
                      
                      onPressed: () {
                        
                        searchController.clear();
                        setState(() {
                          
                          search = "";
                        });
                      },
                      ),
                  ),
                  
                  
                  ],

                  onChanged: (value) {

                    setState(() {
                      
                      search = value;
                    });
                    
                  },


            ),

            
          ),

          SizedBox(

            height: 18,
          ),

          Padding(

            padding: EdgeInsets.symmetric(horizontal: 15),
            
            child : Text("Categories" , style: TextStyle(

            color: Color(0xFF1C134C),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          
          ),
          ),

          SizedBox(

            height: 7,
          ),

          SingleChildScrollView(

            scrollDirection: Axis.horizontal,
            child: Padding(
              
              padding: EdgeInsets.symmetric(horizontal: 15),
              child:   Row(

                spacing: 10,

              children: [

                GestureDetector(

                  onTap: () {
                    
                    setState(() {
                      
                      selectedCategory = "All";
                    });
                  },
                
                child:  Container(

                  padding: EdgeInsets.all(5),

                  decoration: BoxDecoration(

                    color: selectedCategory == "All"? Color(0xFF6E3FE3) : Color(0xFFE9DDF8),
                    borderRadius: BorderRadius.all(Radius.circular(20)),

                  ),

                  child: Text("All" , style: TextStyle(

                    color: selectedCategory == "All"? Colors.white : Color(0xFF77738F),
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),),

                ),
                ),

                GestureDetector(

                  onTap: () {
                    
                    setState(() {
                      
                      selectedCategory = "Comedy";
                    });
                  },
                
                child:  Container(

                  padding: EdgeInsets.all(5),

                  decoration: BoxDecoration(

                    color: selectedCategory == "Comedy"? Color(0xFF6E3FE3) : Color(0xFFE9DDF8),
                    borderRadius: BorderRadius.all(Radius.circular(20)),

                  ),

                  child: Text("Comedy" , style: TextStyle(

                    color: selectedCategory == "Comedy"? Colors.white : Color(0xFF77738F),
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),),

                ),
                ),

                
                 GestureDetector(

                  onTap: () {
                    
                    setState(() {
                      
                      selectedCategory = "Romance";
                    });
                  },
                 
                 child:  Container(

                  padding: EdgeInsets.all(5),

                  decoration: BoxDecoration(

                    color: selectedCategory == "Romance"? Color(0xFF6E3FE3) : Color(0xFFE9DDF8),
                    borderRadius: BorderRadius.all(Radius.circular(20)),

                  ),

                  child: Text("Romance" , style: TextStyle(

                    color: selectedCategory == "Romance"? Colors.white : Color(0xFF77738F),
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),),

                ),
                ),

                 GestureDetector(

                  onTap: () {
                    
                    setState(() {
                      
                      selectedCategory = "Science Fiction";
                    });
                  },
                 
                 child:  Container(

                  padding: EdgeInsets.all(5),

                  decoration: BoxDecoration(

                    color: selectedCategory == "Science Fiction"? Color(0xFF6E3FE3) : Color(0xFFE9DDF8),
                    borderRadius: BorderRadius.all(Radius.circular(20)),

                  ),

                  child: Text("Science Fiction" , style: TextStyle(

                    color: selectedCategory == "Science Fiction"? Colors.white : Color(0xFF77738F),
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),),

                ),
                ),


              ],
            ),
            )
          ),

          SizedBox(

            height: 20,
          ),

          

                if (search.isEmpty && selectedCategory == "All") ...[
          Padding(
            
          padding: EdgeInsetsGeometry.symmetric( horizontal: 15),

          child:  Text("New Books" , style: TextStyle(

            color: Color(0xFF1C134C),
            fontSize: 25,
            fontWeight: FontWeight.w500,
          ),),
          ),

          SizedBox(

            height: 7,
          ),

          SingleChildScrollView(

            scrollDirection: Axis.horizontal,

            child: Row(

              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 12,

              children: [

                SizedBox(width: 5),

                ...newBooks.map((book) {

                  return Builder(
                    
                    builder: (context) {
                  
                  return GestureDetector(

                    onTap: () {
                      
                      Navigator.push(
                        
                        context,
                        MaterialPageRoute(
                          
                          builder: (context) => BookDetails(book: book),
                        ),
                        );
                    },
                  
                  
                  child:  Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Image.asset(
                        book['image'],
                        width: 190,
                        height: 250,
                        fit: BoxFit.cover,
                      ),

                      Text(
                        book['title'],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      Text(
                        book['author'],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      Text(
                        book['category'],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                    ],
                  )
                  );
                  },
                  );

                }),

                SizedBox(width: 5),

              ],
            ),
          ),
          SizedBox(

            height: 7,
          ),

          Padding(
            
          padding: EdgeInsetsGeometry.symmetric( horizontal: 15),

          child:  Text("Recommended" , style: TextStyle(

            color: Color(0xFF1C134C),
            fontSize: 25,
            fontWeight: FontWeight.w500,
          ),),
          ),

          SizedBox(

            height: 7,
          ),

          SingleChildScrollView(

          scrollDirection: Axis.horizontal,

          child: Row(

            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 12,

            children: [

              SizedBox(width: 5),

              ...recommendedBooks.map((book) {

                return Builder(
                  
                  builder: (context) {
                
                return GestureDetector(

                  onTap: () {
                    
                    Navigator.push(
                      
                      context,
                      MaterialPageRoute(
                        
                        builder: (context) => BookDetails(book: book),
                      ),
                      );
                  },
                
                
                child:  Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Image.asset(
                      book['image'],
                      width: 190,
                      height: 250,
                      fit: BoxFit.cover,
                    ),

                    Text(
                      book['title'],
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    Text(
                      book['author'],
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text(
                      book['category'],
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                  ],

                )
                );
                  },
                );

              }),

              SizedBox(width: 5),

            ],

          ),

        ),

        SizedBox(

                width: 5,
              ),

        Padding(
            
          padding: EdgeInsetsGeometry.symmetric( horizontal: 15),

          child:  Text("Popular" , style: TextStyle(

            color: Color(0xFF1C134C),
            fontSize: 25,
            fontWeight: FontWeight.w500,
          ),),
        ),

        SizedBox(

          height: 7,
        ),

        SingleChildScrollView(

  scrollDirection: Axis.horizontal,

  child: Row(

    mainAxisAlignment: MainAxisAlignment.start,
    spacing: 12,

    children: [

      SizedBox(width: 5),

      ...popularBooks.map((book) {

        return Builder(
          
          builder: (context) {
        
        return GestureDetector(
        
        onTap: () {
          
          Navigator.push(
            
            context,
            MaterialPageRoute(
              
              builder: (context) => BookDetails(book: book),
              ),
            );
        },
        child:  Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.asset(
              book['image'],
              width: 190,
              height: 250,
              fit: BoxFit.cover,
            ),

            Text(
              book['title'],
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),

            Text(
              book['author'],
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              book['category'],
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),

          ],

        )
        );
          },
        );

      }),

      SizedBox(width: 5),

    ],

  ),

)
              


        ]

        else ...[

          GridView.builder(

            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: filteredBooks.length,

            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

              crossAxisCount: 2,
              mainAxisExtent: 360,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),

            itemBuilder: (context, index) {
            final book = filteredBooks[index];

            return GestureDetector(


              onTap: () {

                Navigator.push(
                  
                  context,
                  MaterialPageRoute(
                    
                    builder: (context) => BookDetails(book: book),
                    ),
                  );
              },
            
            child:  Column(

              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Image.asset(
                  book['image'],
                  width: 190,
                  height: 250,
                  fit: BoxFit.cover,
                ),

                SizedBox(height: 8),

                Text(
                  book['title'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  book['author'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  book['category'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
              )
            );
  },
),
            ],

              
        
      ],
      ),
      ),

      
      
      
    );
  }
}