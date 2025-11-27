import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io'; 

class gallerypic extends StatefulWidget {
  const gallerypic({super.key});

  @override
  State<gallerypic> createState() => _gallerypicState();
}

class _gallerypicState extends State<gallerypic> {
  // user select kry ga gallery se jo pic leni usy list me aye gi 
  List<File> images=[];
  final picker = ImagePicker();
double  boxsize=0;
  

  // function select image kay leay 
  Future selectpic() async{
    final picked = await picker.pickImage(source:ImageSource.gallery);
    if (picked!=null){
      setState(() {
        images.add(File(picked.path));
      });
    }

  }
  
  
  // 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      appBar: AppBar(title: Text("My gallery"),
      centerTitle: true,
      backgroundColor: Colors.white,
      ),
      body: Padding(padding: EdgeInsets.all(10.0),
      child: GridView.builder(itemCount: images.length,
        gridDelegate:
         SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 8,     
          mainAxisSpacing: 10,  
          childAspectRatio: 1,),
       itemBuilder: (context,index){
        return GestureDetector( onTapDown: (TapDownDetails details) {
          setState(() {
            boxsize=9;
          
            
          });
        },
        onTapUp: (TapUpDetails details) {
          setState(() {
            boxsize=10;
          
          });
        },
        child: AnimatedContainer(duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(8+boxsize ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 1,
                      spreadRadius: 1,
                    )
                  ],
                ),
                
                  child: Image.file(
                    images[index],
                    fit: BoxFit.cover,
                  
                  ),
                ),

        

        );


       }),
       



      ),
    
      floatingActionButton: FloatingActionButton(onPressed:selectpic , child: Icon(Icons.add_a_photo),
      backgroundColor: Colors.purple,
      ), 
      // 

    );
  }
}



