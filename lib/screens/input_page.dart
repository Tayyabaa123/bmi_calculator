import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// --- MAIN APP ENTRY ---
void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: ThemeData.dark(), // Dark theme taake colors ache lagein
  home: InputPage(),
));

// Enum: Male/Female ki pehchan ke liye
enum Gender {
  male, female
}

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  // 1. Data Variables (Dibbe jin mein values save hain)
  Gender? selectedGender;
  int height = 170;
  int weight = 65;
  int age = 22;

  // 2. Colors (Direct yahan set kar diye taake 'k' ka masla na ho)
  Color activeColor = Color(0xFF673AB7);   // Deep Purple (Selected)
  Color inactiveColor = Color(0xFF26294D); // Dark Blue (Not Selected)
  Color accentColor = Color(0xFFE91E63);   // Pink (Buttons ke liye)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0E21), // Poori screen ka background
      appBar: AppBar(
        title: Text("BMI CALCULATOR"),
        centerTitle: true,
        backgroundColor: Color(0xFF0A0E21),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // Sab ko chaurai mein phela do
        children: [
          // --- TOP ROW: MALE & FEMALE ---
          Expanded(
            child: Row(
              children: [
                // MALE CARD
                Expanded(
                  child: customCard(
                    onTap: () => setState(() => selectedGender = Gender.male),
                    color: selectedGender == Gender.male ? activeColor : inactiveColor,
                    child: iconContent(FontAwesomeIcons.mars, "MALE"),
                  ),
                ),
                // FEMALE CARD
                Expanded(
                  child: customCard(
                    onTap: () => setState(() => selectedGender = Gender.female),
                    color: selectedGender == Gender.female ? activeColor : inactiveColor,
                    child: iconContent(FontAwesomeIcons.venus, "FEMALE"),
                  ),
                ),
              ],
            ),
          ),

          // --- MIDDLE CARD: HEIGHT SLIDER ---
          Expanded(
            child: customCard(
              color: inactiveColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("HEIGHT", style: TextStyle(color: Colors.white60)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text("$height", style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold)),
                      Text("cm", style: TextStyle(color: Colors.white60)),
                    ],
                  ),
                  Slider(
                    value: height.toDouble(),
                    min: 100,
                    max: 220,
                    activeColor: accentColor,
                    onChanged: (val) => setState(() => height = val.round()),
                  ),
                ],
              ),
            ),
          ),

          // --- BOTTOM ROW: WEIGHT & AGE ---
          Expanded(
            child: Row(
              children: [
                // WEIGHT CARD
                Expanded(
                  child: customCard(
                    color: inactiveColor,
                    child: counterWidget("WEIGHT", weight, () => setState(() => weight--), () => setState(() => weight++)),
                  ),
                ),
                // AGE CARD
                Expanded(
                  child: customCard(
                    color: inactiveColor,
                    child: counterWidget("AGE", age, () => setState(() => age--), () => setState(() => age++)),
                  ),
                ),
              ],
            ),
          ),

          // --- CALCULATE BUTTON ---
          GestureDetector(
            onTap: () => print("Calculating..."), // Yahan Result page ka rasta ayega
            child: Container(
              color: accentColor,
              height: 70,
              width: double.infinity,
              margin: EdgeInsets.only(top: 10),
              child: Center(child: Text("CALCULATE", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            ),
          ),
        ],
      ),
    );
  }

  // --- CLEAN CODE HELPERS (Chote Functions taake code complex na ho) ---

  // 1. Aik jaisa box banane ke liye
  Widget customCard({required Color color, required Widget child, Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
        child: child,
      ),
    );
  }

  // 2. Icon aur Text ka jora
  Widget iconContent(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 70),
        SizedBox(height: 10),
        Text(label, style: TextStyle(color: Colors.white60)),
      ],
    );
  }

  // 3. Plus/Minus Button wala hissa
  Widget counterWidget(String label, int value, Function() onMinus, Function() onPlus) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: TextStyle(color: Colors.white60)),
        Text("$value", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RawMaterialButton(
              onPressed: onMinus,
              constraints: BoxConstraints.tightFor(width: 45, height: 45),
              shape: CircleBorder(),
              fillColor: Color(0xFF4C4F5E),
              child: Icon(Icons.remove),
            ),
            SizedBox(width: 10),
            RawMaterialButton(
              onPressed: onPlus,
              constraints: BoxConstraints.tightFor(width: 45, height: 45),
              shape: CircleBorder(),
              fillColor: Color(0xFF4C4F5E),
              child: Icon(Icons.add),
            ),
          ],
        )
      ],
    );
  }
}