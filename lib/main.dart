import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // စာအုပ်ဆန်ဆန် သန့်ရှင်းသော အပြာရောင် Theme
        colorSchemeSeed: const Color(0xFF1E88E5),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // နောက်ခံ အဖြူမွဲ
      ),
      home: const VocabularyListScreen(),
    );
  }
}

class VocabularyListScreen extends StatelessWidget {
  const VocabularyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EPS-TOPIK Vocabulary',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: vocabList.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final data = vocabList[index];
          return VocabCard(data: data);
        },
      ),
    );
  }
}

// ဒီဇိုင်းလှလှလေး ဖော်ပြမည့် Card
class VocabCard extends StatelessWidget {
  final WordData data;

  const VocabCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // ၁။ ကိုရီးယားစာလုံး (အဓိက)
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.korean,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1565C0), // အပြာရင့်ရောင်
                    ),
                  ),
                  const SizedBox(height: 8),
                  // အင်္ဂလိပ် နှင့် မြန်မာ
                  Text(
                    "🇬🇧 ${data.english}",
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "🇲🇲 ${data.myanmar}",
                    style: const TextStyle(
                      fontSize: 15, 
                      color: Colors.black87,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ],
              ),
            ),
            
            // ၂။ ဒေါင်လိုက်မျဉ်း
            Container(
              height: 50,
              width: 1,
              color: Colors.grey[300],
              margin: const EdgeInsets.symmetric(horizontal: 16),
            ),

            // ၃။ စာမျက်နှာနံပါတ် (Page No)
            Column(
              children: [
                const Text(
                  "Page",
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD), // အပြာနုရောင် နောက်ခံ
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFBBDEFB)),
                  ),
                  child: Text(
                    data.pageNo,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Data သိမ်းမည့် ပုံစံ
class WordData {
  final String korean;
  final String english;
  final String myanmar;
  final String pageNo;

  WordData(this.korean, this.english, this.myanmar, this.pageNo);
}

// PDF ထဲမှ Data များ (နမူနာ ဖြည့်သွင်းထားခြင်း)
// နောက်ပိုင်း Part 2 ရရင် ဒီစာရင်းအောက်မှာ ထပ်ဖြည့်ရုံပါပဲ။
final List<WordData> vocabList = [
  WordData("간장", "soy sauce", "ပဲငံပြာရည်", "234"),
  WordData("간호사", "nurse", "သူနာပြု", "54"),
  WordData("갈색", "brown", "အညိုရောင်", "194"),
  WordData("갈아타다", "to transfer", "ကားပြောင်းစီးသည်", "164"),
  WordData("감기에 걸리다", "to catch a cold", "အအေးမိသည်", "254"),
  WordData("1월", "January", "ဇန်နဝါရီ", "94"),
  WordData("감사(하다)", "gratitude, to appreciate", "ကျေးဇူးတင်သည်", "311"),
  WordData("2월", "February", "ဖေဖော်ဝါရီ", "94"),
  WordData("갑자기", "suddenly", "ရုတ်တရက်", "154"),
  WordData("3월", "March", "မတ်", "94"),
  WordData("값", "price", "ဈေးနှုန်း", "144"),
  WordData("4월", "April", "ဧပြီ", "94"),
  WordData("값을 깎다", "to bargain", "ဈေးဆစ်သည်", "144"),
  WordData("5월", "May", "မေ", "94"),
  WordData("강", "river", "မြစ်", "214"),
  WordData("6월", "June", "ဇွန်", "94"),
  WordData("가구", "furniture", "ပရိဘောဂ", "71"),
  WordData("가깝다", "to be close", "နီးသည်", "164"),
  WordData("가다", "to go", "သွားသည်", "81"),
  WordData("가을", "fall/autumn", "ဆောင်းဦးရာသီ", "111"),
  WordData("가족", "family", "မိသားစု", "121"),
  WordData("경찰관", "police officer", "ရဲအရာရှိ", "54"),
  WordData("계란", "egg", "ကြက်ဥ", "234"),
  WordData("공원", "park", "ပန်းခြံ", "104"),
  WordData("공항", "airport", "လေဆိပ်", "161"),
  WordData("과일", "fruit", "သစ်သီး", "141"),
  WordData("교통", "transportation", "သယ်ယူပို့ဆောင်ရေး", "204"),
  WordData("기차", "train", "ရထား", "161"),
  WordData("김치찌개", "kimchi stew", "ကင်မ်ချီဟင်းရည်", "131"),
  WordData("낚시(하다)", "to fish", "ငါးမျှားသည်", "220"),
  WordData("날씨", "weather", "ရာသီဥတု", "114"),
  WordData("냉장고", "refrigerator", "ရေခဲသေတ္တာ", "71"),
  WordData("노래방", "karaoke room", "ကာရာအိုကေ", "171"),
  WordData("눈", "eye / snow", "မျက်လုံး / နှင်း", "254"),
  WordData("다리", "leg / bridge", "ခြေထောက် / တံတား", "254"),
  WordData("달력", "calendar", "ပြက္ခဒိန်", "61"),
  WordData("돈", "money", "ပိုက်ဆံ", "144"),
  WordData("드라마", "drama", "ဇာတ်လမ်းတွဲ", "344"),
  WordData("머리", "head / hair", "ခေါင်း / ဆံပင်", "124"),
  WordData("모자", "hat", "ဦးထုပ်", "191"),
  WordData("물", "water", "ရေ", "84"),
  WordData("미용실", "hair salon", "အလှပြင်ဆိုင်", "74"),
  WordData("바나나", "banana", "ငှက်ပျောသီး", "141"),
  WordData("버스", "bus", "ဘတ်စ်ကား", "161"),
  WordData("병원", "hospital", "ဆေးရုံ", "74"),
  WordData("비빔밥", "bibimbap", "ထမင်းသုပ်", "121"),
  WordData("빵", "bread", "ပေါင်မုန့်", "84"),
  WordData("사과", "apple", "ပန်းသီး", "84"),
  WordData("사진", "photo", "ဓာတ်ပုံ", "220"),
  WordData("산", "mountain", "တောင်", "214"),
  WordData("서점", "bookstore", "စာအုပ်ဆိုင်", "74"),
  WordData("선생님", "teacher", "ဆရာ/ဆရာမ", "54"),
  WordData("손", "hand", "လက်", "254"),
  WordData("수박", "watermelon", "ဖရဲသီး", "141"),
  WordData("시장", "market", "ဈေး", "74"),
  WordData("식당", "restaurant", "စားသောက်ဆိုင်", "74"),
  WordData("신문", "newspaper", "သတင်းစာ", "84"),
  WordData("안경", "glasses", "မျက်မှန်", "61"),
  WordData("약국", "pharmacy", "ဆေးဆိုင်", "74"),
  WordData("어머니", "mother", "အမေ", "121"),
  WordData("얼굴", "face", "မျက်နှာ", "124"),
  WordData("여권", "passport", "နိုင်ငံကူးလက်မှတ်", "274"),
  WordData("여행", "travel", "ခရီးသွားခြင်း", "211"),
  WordData("영화", "movie", "ရုပ်ရှင်", "220"),
  WordData("오렌지", "orange", "လိမ္မော်သီး", "141"),
  WordData("우유", "milk", "နွားနို့", "84"),
  WordData("운동", "exercise", "လေ့ကျင့်ခန်း", "81"),
  WordData("은행", "bank", "ဘဏ်", "74"),
  WordData("의사", "doctor", "ဆရာဝန်", "54"),
  WordData("의자", "chair", "ထိုင်ခုံ", "71"),
  WordData("이름", "name", "နာမည်", "51"),
  WordData("인터넷", "internet", "အင်တာနက်", "220"),
  WordData("자동차", "car", "ကား", "161"),
  WordData("자전거", "bicycle", "စက်ဘီး", "161"),
  WordData("전화", "telephone", "ဖုန်း", "81"),
  WordData("주스", "juice", "ဖျော်ရည်", "84"),
  WordData("지하철", "subway", "မြေအောက်ရထား", "161"),
  WordData("집", "house", "အိမ်", "74"),
  WordData("책", "book", "စာအုပ်", "84"),
  WordData("책상", "desk", "စာကြည့်စားပွဲ", "71"),
  WordData("축구", "soccer", "ဘောလုံး", "220"),
  WordData("친구", "friend", "သူငယ်ချင်း", "94"),
  WordData("침대", "bed", "ကုတင်", "71"),
  WordData("커피", "coffee", "ကော်ဖီ", "84"),
  WordData("컴퓨터", "computer", "ကွန်ပျူတာ", "61"),
  WordData("텔레비전", "television", "ရုပ်မြင်သံကြား", "71"),
  WordData("펜", "pen", "ဘောပင်", "61"),
  WordData("편지", "letter", "စာ", "271"),
  WordData("포도", "grape", "စပျစ်သီး", "141"),
  WordData("학교", "school", "ကျောင်း", "74"),
  WordData("학생", "student", "ကျောင်းသား", "54"),
  WordData("한국", "Korea", "ကိုရီးယား", "51"),
  WordData("휴대전화", "mobile phone", "လက်ကိုင်ဖုန်း", "61"),
  WordData("KTX", "Highspeed train", "KTX အမြန်ရထား", "161"),
  WordData("K-Pop", "K-pop", "ကိုရီးယား ပေါ့ပ်ဂီတ", "344"),
];