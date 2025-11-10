import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

final player=AudioPlayer()..setReleaseMode(ReleaseMode.loop);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final tabs=[
    Screen1(),
    Screen2(),
    Screen3(),
    Screen4(),
  ];

  int previousIndex=0;
  int currentIndex=0;

  @override
  Widget build(BuildContext context) {
    if (currentIndex==0) player.play(AssetSource("1.mp3"));
    return Scaffold(
      appBar: AppBar(
        title: Text("我的自傳"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
                             type: BottomNavigationBarType.fixed,
                             backgroundColor: Colors.blue,
                             selectedItemColor: Colors.white,
                             selectedFontSize: 18,
                             unselectedFontSize: 14,
                             iconSize: 30,
                             currentIndex: currentIndex,
                             items: [
                               BottomNavigationBarItem(icon: currentIndex==0? Image.asset('assets/a1.png', width: 40, height: 40,):Image.asset('assets/a11.png', width: 30, height: 30,), label:"自我介紹",),
                               BottomNavigationBarItem(icon: currentIndex==1? Image.asset('assets/a2.png', width: 40, height: 40,):Image.asset('assets/a21.png', width: 30, height: 30,), label:"學習歷程",),
                               BottomNavigationBarItem(icon: currentIndex==2? Image.asset('assets/a3.jpg', width: 40, height: 40,):Image.asset('assets/a31.jpg', width: 30, height: 30,), label:"學習計畫",),
                               BottomNavigationBarItem(icon: currentIndex==3? Image.asset('assets/a4.png', width: 40, height: 40,):Image.asset('assets/a41.png', width: 30, height: 30,), label:"專業方向",),
                             ],
                             onTap: (index) {
                               setState(() {
                                 previousIndex=currentIndex;
                                 currentIndex=index;
                                 if (index==0) {
                                    if (previousIndex==currentIndex) player.resume();
                                    player.stop();
                                    player.play(AssetSource("1.mp3"));
                                 }
                                 if (index==1) {
                                   if (previousIndex==currentIndex) player.resume();
                                   player.stop();
                                   player.play(AssetSource("2.mp3"));
                                 }
                                 if (index==2) {
                                   if (previousIndex==currentIndex) player.resume();
                                   player.stop();
                                   player.play(AssetSource("3.mp3"));
                                 }
                                 if (index==3) {
                                   if (previousIndex==currentIndex) player.resume();
                                   player.stop();
                                   player.play(AssetSource("4.mp3"));
                                 }
                               });
                             },
                           ),
    );
  }
}

class Screen1 extends StatelessWidget {
  Screen1({super.key});

  String s1="我叫徐博凱，出生於屏東的一個溫馨小家庭。雖然家裡的經濟並不寬裕，但爸爸和媽媽始終努力工作，支持我一路讀書到大學，給了我最穩定的後盾。"

  "我在高職時選讀電子科，第一次接觸到程式語言，便對這個領域產生了濃厚的興趣。每當我成功解決一個程式問題或完成一個專案時，那種成就感讓我更加確定，這就是我想走的方向。"

  "因此，大學我選擇了資訊工程系，希望能更深入學習程式設計與電腦科學的知識。來到高雄科技大學後，我不僅學到了許多專業技能，也培養了面對困難時不放棄、勇於挑戰的態度。"

  "目前我已經是大三的學生，對未來的方向也越來越明確——我希望能持續精進自己的技術，讓「興趣」成為「專業」，未來找到一份能發揮所長的工作。更重要的是，我希望有一天能用自己的能力回報父母，讓他們不再為生活而辛苦奔波。";



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          //標題
          Padding(
            padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
            child: Text("Who am I", style: TextStyle(fontSize: 32,
                                                     fontWeight: FontWeight.bold),
                   ),
          ),
          //自傳部分
          Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 3,),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.amberAccent, offset: Offset(6,6)),
              ],
            ),
            child: Text(s1, style: TextStyle(fontSize: 20,)),
          ),
          SizedBox(height: 15),
          Container(
            color: Colors.redAccent,
            child: Image.asset('assets/a1.png'),
            width: 200,
            height: 200,
          ),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(image: AssetImage('assets/a2.png'), fit: BoxFit.cover),
                ),
              ),
              //SizedBox(width: 10,),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(image: AssetImage('assets/a3.jpg'), fit: BoxFit.cover),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //第一部分: 證照
              Text(
              "證照:",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                imageBox('assets/License_1.jpg'),
                imageBox('assets/License_2.jpg'),
                ],
              ),

              SizedBox(height: 20),

              //第二部分: 獎狀
              Text(
                "獎狀:",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  imageBox('assets/Certificate_1.jpg'),
                ],
              ),

              SizedBox(height: 20),

              //第三部分: 專題製作
              Text(
                "專題製作:",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  imageBox('assets/github_qrcode_1.png'),
                ],
              ),

              SizedBox(height: 20),
            ],




          ),
      )
    );

  }
  // 🔹 一定要在 Screen2 class 裡
  Widget imageBox(String assetPath) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent, width: 2), // 邊框
        borderRadius: BorderRadius.circular(15), // 圓角
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15), // 同樣的圓角
        child: Image.asset(
          assetPath,
          fit: BoxFit.contain, // 保留完整圖片
        ),
      ),
    );
  }
}

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  final String goal = "學會 Python 資料處理，並且學會運用模型預測 NBA 賽事。";

  final String Method = "● 線上課程（Coursera、YouTube）\n"
                        "● 每天練習程式 1 小時\n"
                        "● 做專題，把理論應用到實際問題\n"
                        "● 讀英文論文並做筆記";

  final String Content =  "● 程式設計：資料結構、演算法\n"
                          "● 資料分析：Pandas、NumPy、Matplotlib\n"
                          "● 機器學習：Scikit-learn、PyTorch\n"
                          "● 英語能力：單字、閱讀、聽力";

  final String Schedule =   "● 週一至週五：每天 1 小時程式練習\n"
                            "● 週末：專題實作或複習。\n"
                            "● 每月回顧一次，檢視目標達成度。";


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(  // 🔹 可捲動
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 標題
          Center(
            child: Text(
              "學習計畫",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 20),

          Text(
            "1. 學習目標",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity, // 充滿畫面寬度
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
            ),
            child: Text(
              goal,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.justify, // 對齊文字
            ),
          ),
          SizedBox(height: 10),
          imageBox('assets/python.webp'), // QR code 圖片
          SizedBox(height: 20),

          Text(
            "2. 學習方法",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity, // 充滿畫面寬度
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
            ),
            child: Text(
              Method,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.justify, // 對齊文字
            ),
          ),

          SizedBox(height: 10),
          Text(
            "3. 學習內容",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity, // 充滿畫面寬度
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
            ),
            child: Text(
              Content,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.justify, // 對齊文字
            ),
          ),

          SizedBox(height: 10),
          Text(
            "4. 時間安排",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity, // 充滿畫面寬度
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
            ),
            child: Text(
              Schedule,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.justify, // 對齊文字
            ),
          ),
        ],
      ),
    );
  }

  // 共用圖片函數
  Widget imageBox(String assetPath) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent, width: 2), // 邊框
        borderRadius: BorderRadius.circular(15), // 圓角
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15), // 同樣的圓角
        child: Image.asset(
          assetPath,
          fit: BoxFit.contain, // 保留完整圖片
        ),
      ),
    );
  }
}

class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  final String Career_goals =   "● AI/機器學習方向";

  final String Professional_skills =    "● Python, PyTorch, Scikit-learn\n"
                                        "● 資料分析與模型訓練";

  final String Project_direction =    "● NBA 賽事勝率預測系統\n"
                                      "● 個人作品集網站";

  final String Long_term_goal =    "● 成為專業 AI 工程師\n"
                                   "● 能獨立完成專案並應用於實務";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(  // 🔹 可捲動
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 標題
          Center(
          child: Text(
          "專業方向",
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          ),
          SizedBox(height: 20),

          Text(
          "1. 職涯目標",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
          width: double.infinity, // 充滿畫面寬度
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
          ),
          child: Text(
            Career_goals,
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.justify, // 對齊文字
          ),
          ),
          SizedBox(height: 10),

          Text(
            "2. 專業技能",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity, // 充滿畫面寬度
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
            ),
            child: Text(
              Professional_skills,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.justify, // 對齊文字
            ),
          ),
          SizedBox(height: 10),

          Text(
            "3. 專案方向",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity, // 充滿畫面寬度
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
            ),
            child: Text(
              Project_direction,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.justify, // 對齊文字
            ),
          ),
          SizedBox(height: 10),

          Text(
            "4. 專案方向",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity, // 充滿畫面寬度
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.amberAccent, offset: Offset(4,4))],
            ),
            child: Text(
              Long_term_goal,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.justify, // 對齊文字
            ),
          ),
          SizedBox(height: 10),

        ]
      )
    );
  }
}
