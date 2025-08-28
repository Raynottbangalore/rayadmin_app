class School {
  final String image;
  final String title;
  final String affiliation;
  final String place;
  final int minFee;
  final int maxFee;
  final double rating;
  final int estab;
  final String address;
  final String grade;
  final int annualfee;
  final dynamic ratio;

  School(
      this.ratio, {
        required this.image,
        required this.title,
        required this.affiliation,
        required this.place,
        required this.minFee,
        required this.maxFee,
        required this.rating,
        required this.estab,
        required this.address,
        required this.grade,
        required this.annualfee,
      });
}

List<School> schools = [
  School(
    "Not Specified",
    image: "assets/images/school.jpg",
    title: "New Horizon International School",
    affiliation: "CBSE/ICSE",
    place: "Hennur Main Road",
    minFee: 154900,
    maxFee: 221900,
    rating: 4.7,
    estab: 1970,
    address: "Hennur Main Road,Kothanur,Bengaluru,Karnataka 560077",
    grade: "Pre-Primary to 12th",
    annualfee: 178000,
  ),
  School(
    "15:1",
    image: "assets/images/school3.jpg",
    title: "Trio World Academy",
    affiliation: "IB,CISCE,/IGCSE",
    place: "Sahakar Nagar",
    minFee: 200000,
    maxFee: 250000,
    rating: 4.8,
    estab: 2007,
    address:
    "3/5,Kodigehalli MAin Road,Sahakar Nagar,Bengaluru,Karnataka 560092",
    grade: "Nursery to 12th",
    annualfee: 200000,
  ),
  School(
    "Not Specified",
    image: "assets/images/school4.jpg",
    title: "Harrow International School",
    affiliation: "IB",
    place: "Devanahalli",
    minFee: 180000,
    maxFee: 230000,
    rating: 4.9,
    estab: 2023,
    address:
    "Opposite DC Office,National Highway 648,Doddaballapur Main Road,Devanahalli,Bengaluru,Karntaka",
    grade: "Ages 5 - 18",
    annualfee: 150000,
  ),
  School(
    "30:1",
    image: "assets/images/school5.jpg",
    title: "Greenwood High International",
    affiliation: "IB,ICSE,IGCSE",
    place: "Sarjapur Road",
    minFee: 190000,
    maxFee: 240000,
    rating: 4.7,
    estab: 2004,
    address:
    " No.8-14, Chikkawadayarapura, near Heggondahalli, Gunjur Post, Varthur Sarjapur, Bengaluru, Karnataka 560087",
    grade: "Nursery to 12th",
    annualfee: 300000,
  ),
  School(
    "Not Specified",
    image: "assets/images/school2.jpg",
    title: "MS Dhoni Global School",
    affiliation: "CBSE",
    place: "Halasuru",
    minFee: 145000,
    maxFee: 290000,
    rating: 4.5,
    estab: 2000,
    address: "HSR Layout, Bengaluru, Karnataka",
    grade: "Not Specified",
    annualfee: 180000,
  ),
  School(
    "Not specified",
    image: "assets/images/school6.jpg",
    title: "National Hill View Public School",
    affiliation: "IB/IGCSE",
    place: "Rajarajeshwari Nagar",
    minFee: 100000,
    maxFee: 280000,
    rating: 4.9,
    estab: 1999,
    address: "Gattigere, RR Nagar, Bengaluru, Karnataka",
    grade: "Not Specified",
    annualfee: 10559,
  ),
  School(
    "Not Specified",
    image: "assets/images/school7.jpg",
    title: "HMR International School",
    affiliation: "Not Specified",
    place: "Sultan Road",
    minFee: 110000,
    maxFee: 300000,
    rating: 4.9,
    estab: 1997,
    address: " HBR Layout 4th Block, Bengaluru, Karnataka",
    grade: "Not Specified",
    annualfee: 70000,
  ),
  School(
    "Not Specified",
    image: "assets/images/school8.jpg",
    title: "Martin Luther Public School",
    affiliation: "Not Specified",
    place: "Banashankari",
    minFee: 10000,
    maxFee: 120000,
    rating: 4.7,
    estab: 1980,
    address: "15th Main Road, Girinagara, Bengaluru, Karnataka 560085",
    grade: "Not Specified",
    annualfee: 22800,
  ),
  School(
    "Not Specified",
    image: "assets/images/school9.jpg",
    title: "Canadian International School",
    affiliation: "Not Specified",
    place: "Yelahanka",
    minFee: 10000,
    maxFee: 100000,
    rating: 4.9,
    estab: 2003,
    address: "Yelahanka, Bengaluru, Karnataka",
    grade: "Not Specified",
    annualfee: 70000,
  ),
];
