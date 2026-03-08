// Data Model Class
class WordData {
  final String korean;
  final String english;
  final String burmese;

  WordData({
    required this.korean,
    required this.english,
    required this.burmese,
  });
}

// Data List (ဂဏန်းများ ဖြုတ်ပြီး၊ မြန်မာပြန် ထည့်ပြီးသား)
final List<WordData> vocabList = [
  WordData(korean: "1월", english: "January", burmese: "ဇန်နဝါရီ"),
  WordData(korean: "2월", english: "February", burmese: "ဖေဖော်ဝါရီ"),
  WordData(korean: "3월", english: "March", burmese: "မတ်"),
  WordData(korean: "4월", english: "April", burmese: "ဧပြီ"),
  WordData(korean: "5월", english: "May", burmese: "မေ"),
  WordData(korean: "6월", english: "June", burmese: "ဇွန်"),
  WordData(korean: "7월", english: "July", burmese: "ဇူလိုင်"),
  WordData(korean: "8월", english: "August", burmese: "ဩဂုတ်"),
  WordData(korean: "9월", english: "September", burmese: "စက်တင်ဘာ"),
  WordData(korean: "10월", english: "October", burmese: "အောက်တိုဘာ"),
  WordData(korean: "11월", english: "November", burmese: "နိုဝင်ဘာ"),
  WordData(korean: "12월", english: "December", burmese: "ဒီဇင်ဘာ"),
  WordData(korean: "KTX", english: "Highspeed train", burmese: "ကိုရီးယား အမြန်ရထား"),
  WordData(korean: "K-댄스", english: "K-dance", burmese: "ကိုရီးယား အက"),
  WordData(korean: "K-드라마", english: "K-drama", burmese: "ကိုရီးယား ဇာတ်လမ်းတွဲ"),
  WordData(korean: "K-뷰티", english: "K-beauty", burmese: "ကိုရီးယား အလှအပ"),
  WordData(korean: "K-예능", english: "K-variety show", burmese: "ကိုရီးယား ဖျော်ဖြေရေး"),
  WordData(korean: "K-웹툰", english: "K-webtoon", burmese: "ကိုရီးယား ဝက်ဘ်ကွန်းမစ်"),
  WordData(korean: "K-팝", english: "K-pop", burmese: "ကိုရီးယား ပေါ့ပ်ဂီတ"),
  WordData(korean: "K-푸드", english: "K-food", burmese: "ကိုရီးယား အစားအစာ"),
];