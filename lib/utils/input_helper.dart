import 'dart:io';


class InputHelper {


  static String getString(String message){

    while(true){

      stdout.write(message);

      String input = stdin.readLineSync() ?? "";


      if(input.trim().isNotEmpty){

        return input.trim();

      }


      print("Input cannot be empty. Try again.");

    }

  }




  static int getInt(String message){

    while(true){

      stdout.write(message);


      String input = stdin.readLineSync() ?? "";


      int? value = int.tryParse(input);



      if(value != null){

        return value;

      }


      print("Please enter a valid number.");

    }


  }



}