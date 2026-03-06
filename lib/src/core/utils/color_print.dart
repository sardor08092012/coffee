class ColorCodes {
  static const String reset = '\x1B[0m';
  static const String red = '\x1B[31m';
  static const String green = '\x1B[32m';
  static const String yellow = '\x1B[33m';
}

void printYellow(String text) {
  print('${ColorCodes.yellow}$text${ColorCodes.reset}');
}

void printRed(String text) {
  print('${ColorCodes.red}$text${ColorCodes.reset}');
}

void printGreen(String text) {
  print('${ColorCodes.green}$text${ColorCodes.reset}');
}

void printColor(String text, String color) {
  String colorCode;
  
  switch (color.toLowerCase()) {
    case 'yellow':
      colorCode = ColorCodes.yellow;
      break;
    case 'red':
      colorCode = ColorCodes.red;
      break;
    case 'green':
      colorCode = ColorCodes.green;
      break;
    default:
      colorCode = ColorCodes.reset;
  }
  
  print('$colorCode$text${ColorCodes.reset}');
}