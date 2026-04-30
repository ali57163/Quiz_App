import 'package:hello_flutter/Projects/Quiz_App/Models/QuestionsModel.dart';

class Questionlist {
  List get questionList => _questionList;
  List get randomList => _randomList;

  List<int> _randomList = List.generate(100, (i) => i);

  final List<Question> _questionList = [
    Question(question: "5 + 7 = ?", answer: 12),
    Question(question: "12 * 3 = ?", answer: 36),
    Question(question: "100 / 4 = ?", answer: 25),
    Question(question: "15 - 9 = ?", answer: 6),
    Question(question: "9^2 = ?", answer: 81),
    Question(question: "144 / 12 = ?", answer: 12),
    Question(question: "7 * 8 = ?", answer: 56),
    Question(question: "200 - 75 = ?", answer: 125),
    Question(question: "3^3 = ?", answer: 27),
    Question(question: "81 / 9 = ?", answer: 9),

    Question(
      question: "Türkiye Cumhuriyeti kaç yılında kuruldu?",
      answer: 1923,
    ),
    Question(question: "İstanbul'un fethi kaç yılında?", answer: 1453),
    Question(question: "I. Dünya Savaşı kaç yılında başladı?", answer: 1914),
    Question(question: "II. Dünya Savaşı kaç yılında bitti?", answer: 1945),
    Question(question: "Ankara başkent ne zaman oldu?", answer: 1923),
    Question(question: "Magna Carta hangi yıl?", answer: 1215),
    Question(question: "Fransız İhtilali hangi yıl?", answer: 1789),
    Question(question: "Amerika'nın keşfi hangi yıl?", answer: 1492),
    Question(
      question: "Roma İmparatorluğu Batı’da ne zaman yıkıldı?",
      answer: 476,
    ),
    Question(question: "Berlin Duvarı ne zaman yıkıldı?", answer: 1989),

    Question(question: "25 * 4 = ?", answer: 100),
    Question(question: "18 + 27 = ?", answer: 45),
    Question(question: "72 / 8 = ?", answer: 9),
    Question(question: "90 - 33 = ?", answer: 57),
    Question(question: "11^2 = ?", answer: 121),
    Question(question: "6 * 14 = ?", answer: 84),
    Question(question: "64 / 2 = ?", answer: 32),
    Question(question: "7^2 = ?", answer: 49),
    Question(question: "150 - 60 = ?", answer: 90),
    Question(question: "13 * 7 = ?", answer: 91),

    Question(question: "Osmanlı Devleti kaç yılında kuruldu?", answer: 1299),
    Question(question: "Fatih Sultan Mehmet kaç yılında doğdu?", answer: 1432),
    Question(
      question: "Kanuni Sultan Süleyman kaç yılında öldü?",
      answer: 1566,
    ),
    Question(question: "TBMM kaç yılında açıldı?", answer: 1920),
    Question(question: "Lozan Antlaşması kaç yılında?", answer: 1923),
    Question(question: "Kurtuluş Savaşı kaç yılında başladı?", answer: 1919),
    Question(question: "Atatürk kaç yılında doğdu?", answer: 1881),
    Question(question: "Atatürk kaç yılında vefat etti?", answer: 1938),
    Question(question: "Cumhuriyet kaç yaşında (2023)?", answer: 100),
    Question(question: "Ay’a ilk iniş yılı?", answer: 1969),

    Question(question: "45 + 55 = ?", answer: 100),
    Question(question: "8 * 9 = ?", answer: 72),
    Question(question: "144 / 6 = ?", answer: 24),
    Question(question: "200 - 120 = ?", answer: 80),
    Question(question: "10^3 = ?", answer: 1000),
    Question(question: "16 * 5 = ?", answer: 80),
    Question(question: "81 / 3 = ?", answer: 27),
    Question(question: "6^3 = ?", answer: 216),
    Question(question: "300 - 123 = ?", answer: 177),
    Question(question: "22 * 4 = ?", answer: 88),

    Question(question: "NATO kaç yılında kuruldu?", answer: 1949),
    Question(question: "Avrupa Birliği temeli hangi yıl?", answer: 1957),
    Question(
      question: "Birleşmiş Milletler kaç yılında kuruldu?",
      answer: 1945,
    ),
    Question(question: "Soğuk Savaş yaklaşık hangi yıl başladı?", answer: 1947),
    Question(question: "Soğuk Savaş ne zaman bitti?", answer: 1991),
    Question(
      question: "Çin Halk Cumhuriyeti kaç yılında kuruldu?",
      answer: 1949,
    ),
    Question(
      question: "Japonya’ya atom bombası hangi yıl atıldı?",
      answer: 1945,
    ),
    Question(question: "Türkiye NATO’ya ne zaman girdi?", answer: 1952),
    Question(question: "Euro para birimi ne zaman kullanıldı?", answer: 2002),
    Question(
      question: "İnternetin yaygınlaşması hangi yıllar (yaklaşık)?",
      answer: 1990,
    ),

    Question(question: "17 + 28 = ?", answer: 45),
    Question(question: "9 * 11 = ?", answer: 99),
    Question(question: "121 / 11 = ?", answer: 11),
    Question(question: "250 - 75 = ?", answer: 175),
    Question(question: "12^2 = ?", answer: 144),
    Question(question: "14 * 6 = ?", answer: 84),
    Question(question: "200 / 5 = ?", answer: 40),
    Question(question: "5^4 = ?", answer: 625),
    Question(question: "400 - 150 = ?", answer: 250),
    Question(question: "19 * 3 = ?", answer: 57),

    Question(question: "Türkiye’de ilk anayasa yılı?", answer: 1876),
    Question(question: "Osmanlı’da Tanzimat Fermanı yılı?", answer: 1839),
    Question(question: "Islahat Fermanı yılı?", answer: 1856),
    Question(question: "Cumhuriyet ilanı yılı?", answer: 1923),
    Question(question: "İlk dünya kupası yılı?", answer: 1930),
    Question(question: "UEFA kuruluş yılı?", answer: 1954),
    Question(question: "Google kuruluş yılı?", answer: 1998),
    Question(question: "Apple kuruluş yılı?", answer: 1976),
    Question(question: "Microsoft kuruluş yılı?", answer: 1975),
    Question(question: "Facebook kuruluş yılı?", answer: 2004),
  ];
}
