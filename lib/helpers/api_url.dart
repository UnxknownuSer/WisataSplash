class ApiUrl {
  static const String baseUrl = 'http://localhost:8080';

  static const String registrasi = baseUrl + '/registrasi';
  static const String login = baseUrl + '/login/';
  static const String listWisata = baseUrl + '/wisata/';
  static const String createWisata = baseUrl + '/wisata/';

  static String updateWisata(int id) {
    return baseUrl + '/wisata/' + id.toString();
  }

  static String showWisata(int id) {
    return baseUrl + '/wisata/' + id.toString();
  }

  static String deleteWisata(int id) {
    return baseUrl + '/wisata/' + id.toString();
  }
}
