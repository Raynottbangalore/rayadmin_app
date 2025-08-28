
class Colleges {
  final String name;
  final int minFee;
  final int maxFee;
  final String spclize;
  final String type;
  final String image;
  final String place;
  final double rating;
  final dynamic estab;
  final String accredit;
  final String address;
  final String courses;
  final String duration;
  final dynamic ratio;
  final dynamic percentage;
  final dynamic annualfee;
  final String affiliated;

  Colleges(
      this.image,
      this.place,
      this.rating,
      this.minFee,
      this.maxFee, this.estab, this.accredit, this.address, this.courses, this.duration, this.ratio, this.percentage, this.annualfee, this.affiliated, {
        required this.name,
        required this.spclize,
        required this.type,
      });
}

List<Colleges> collegelist = [
  Colleges(
    "assets/images/college.jpg",
    "Hosur Road",
    4.8,
    120000,
    250000,
    1969,
    "NAAC A+ Grade",
    "Hosur Road,Bengaluru,Karnataka",
    "UG,PG,Sciences,Law,Commerce",
    "3 - 5 years","25:1","Not Specified",650000,
    "Autonomous",
    name: "Christ University",
    spclize: "Arts, Science, Commerce, Management",
    type: "PRIVATE UNIVERSITY",
  ),
  Colleges(
    "assets/images/anand polytechnic.webp",
    "KR Road",
    4.5,
    80000,
    120000,
    1979,"NBA","KR Road,Bengaluru,Karntaka",
    "UG,PG in Engineering and Technology",
    "4 - 5 years",
    "Not Specified",
    "Not Specified",
    400000,"VTU",
    name: "Bangalore Institute of Technology",
    spclize: "Engineering, Commerce",
    type: "AUTONOMOUS",
  ),
  Colleges(
    "assets/images/rungta dental.webp",
    "Brigade Road",
    4.6,
    75000,
    155000,
    1882,
    "Not Specified",
    "Lalbagh Road,Bengaluru,Karntaka",
    "UG in Arts,Science  and Commerce",
    "3 years","Not Specified","Not Specified",
    500000,"Autonomous",
    name: "St. Joseph's College",
    spclize: "Arts, Science, Commerce, Management",
    type: "PRIVATE",
  ),
  Colleges(
    "assets/images/university.webp",
    "Malleswaram",
    4.7,
    90000,
    180000,
    1948,
    "Not Specified",
    "Palace Road,Vasanthnagar,Bengaluru,Karnataka",
    "UG and PG in Arts,Science  and Commerce",
    "3 - 4 years","Not Specified","Not Specified",450000,"Autonomous",
    name: "Mount Carmel College",
    spclize: "Law",
    type: "PRIVATE",
  ),
  Colleges(
    "assets/images/college1.jpg",
    "Mysuru Road",
    4.5,
    250000,
    350000,
    1963,
    "NBA","Mysore Road,Bengaluru,Karnataka",
    "UG and PG in Engineering and Technology",
    "4 - 6 years",
    "Not Specified","Not Specified",
    600000,"VTU",
    name: "RV College of Engineering",
    spclize: "Engineering",
    type: "AUTONOMOUS",
  ),
  Colleges(
    "assets/images/college2.jpg",
    "Kalasipalyam",
    4.5,
    110000,
    340000,
    1955,
    "Not Specified",
    "K.R Road Bengaluru,Karnataka",
    "UG and PG in medical and Health Science",
    "5.5 years", "Not Specified", "Not Specified",3000000,"RGU",
    name: "Bangalore Medical College",
    spclize: "MBBS,Nursing,MD/MS",
    type: "PUBLIC",
  ),
  Colleges(
    "assets/images/college3.jpg",
    "Bilekahalli",
    5,
    850000,
    2500000,
    1974,
    "EFMD,EQUIS",
    "Bannerghatta Road,Bengaluru,Karnataka",
    "PG and Doctoral programs in Management",
    "5 years", "Not Specified", "Not Specified",2400000,"RGU",
    name: "Indian Institute of Management",
    spclize: "Management",
    type: "AUTONOMOUS",
  ),
];
List<String> images = [
  "assets/images/college.jpg",
  "assets/images/college3.jpg",
      "assets/images/college1.jpg",
      "assets/images/college2.jpg",
  "assets/images/university.webp"
];