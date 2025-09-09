import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:intl/intl.dart';

void main() {
  tz.initializeTimeZones();
  runApp(const TimezoneClarity());
}

class TimezoneClarity extends StatelessWidget {
  const TimezoneClarity({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TimezoneClarity',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TimezoneComparisonScreen(),
    );
  }
}

class TimezoneComparisonScreen extends StatefulWidget {
  const TimezoneComparisonScreen({super.key});

  @override
  State<TimezoneComparisonScreen> createState() => _TimezoneComparisonScreenState();
}

class _TimezoneComparisonScreenState extends State<TimezoneComparisonScreen> {
  String _leftTimezone = 'America/Mexico_City'; // Default to Mexico
  String _rightTimezone = 'Europe/Rome'; // Default to Rome
  Timer? _timer;
  
  // Comprehensive list of major and medium cities worldwide with user-friendly names
  final Map<String, String> _timezones = {
    // North America - USA - Eastern Time Zone
    'America/New_York': '🇺🇸🗽📈🥯 New York, USA',
    'America/New_York_Brooklyn': '🇺🇸 Brooklyn, USA',
    'America/New_York_Queens': '🇺🇸 Queens, USA',
    'America/New_York_Manhattan': '🇺🇸 Manhattan, USA',
    'America/New_York_Bronx': '🇺🇸 Bronx, USA',
    'America/New_York_Philadelphia': '🇺🇸 Philadelphia, USA',
    'America/New_York_Charlotte': '🇺🇸 Charlotte, USA',
    'America/New_York_Jacksonville': '🇺🇸 Jacksonville, USA',
    'America/New_York_Columbus': '🇺🇸 Columbus, USA',
    'America/New_York_Indianapolis': '🇺🇸 Indianapolis, USA',
    'America/New_York_Boston': '🇺🇸 Boston, USA',
    'America/New_York_Washington': '🇺🇸👨‍⚖️🏦 Washington DC, USA',
    'America/New_York_Nashville': '🇺🇸 Nashville, USA',
    'America/New_York_Baltimore': '🇺🇸 Baltimore, USA',
    'America/New_York_Louisville': '🇺🇸 Louisville, USA',
    'America/New_York_Milwaukee': '🇺🇸 Milwaukee, USA',
    'America/New_York_Portland': '🇺🇸 Portland, Maine, USA',
    'America/New_York_Virginia_Beach': '🇺🇸 Virginia Beach, USA',
    'America/New_York_Atlanta': '🇺🇸 Atlanta, USA',
    'America/New_York_Raleigh': '🇺🇸 Raleigh, USA',
    'America/New_York_Miami': '🇺🇸🌴 Miami, USA',
    'America/New_York_Tampa': '🇺🇸 Tampa, USA',
    'America/New_York_Orlando': '🇺🇸 Orlando, USA',
    'America/New_York_Pittsburgh': '🇺🇸 Pittsburgh, USA',
    'America/New_York_Cincinnati': '🇺🇸 Cincinnati, USA',
    'America/New_York_Cleveland': '🇺🇸 Cleveland, USA',
    'America/New_York_Buffalo': '🇺🇸 Buffalo, USA',
    'America/New_York_Newark': '🇺🇸 Newark, USA',
    'America/New_York_Toledo': '🇺🇸 Toledo, USA',
    'America/New_York_Fort_Wayne': '🇺🇸 Fort Wayne, USA',
    
    // North America - USA - Central Time Zone
    'America/Chicago': '🇺🇸 Chicago, USA',
    'America/Chicago_Houston': '🇺🇸 Houston, USA',
    'America/Chicago_San_Antonio': '🇺🇸 San Antonio, USA',
    'America/Chicago_Dallas': '🇺🇸🤠🤯 Dallas, USA',
    'America/Chicago_Austin': '🇺🇸🤠 Austin, USA',
    'America/Chicago_Fort_Worth': '🇺🇸 Fort Worth, USA',
    'America/Chicago_Oklahoma_City': '🇺🇸 Oklahoma City, USA',
    'America/Chicago_Memphis': '🇺🇸 Memphis, USA',
    'America/Chicago_Kansas_City': '🇺🇸 Kansas City, USA',
    'America/Chicago_New_Orleans': '🇺🇸 New Orleans, USA',
    'America/Chicago_Omaha': '🇺🇸 Omaha, USA',
    'America/Chicago_Minneapolis': '🇺🇸 Minneapolis, USA',
    'America/Chicago_Tulsa': '🇺🇸 Tulsa, USA',
    'America/Chicago_Wichita': '🇺🇸 Wichita, USA',
    'America/Chicago_Arlington': '🇺🇸 Arlington, USA',
    'America/Chicago_St_Louis': '🇺🇸 St. Louis, USA',
    'America/Chicago_Corpus_Christi': '🇺🇸 Corpus Christi, USA',
    'America/Chicago_Plano': '🇺🇸 Plano, USA',
    'America/Chicago_Lubbock': '🇺🇸 Lubbock, USA',
    'America/Chicago_Laredo': '🇺🇸 Laredo, USA',
    'America/Chicago_Madison': '🇺🇸 Madison, USA',
    'America/Chicago_Des_Moines': '🇺🇸 Des Moines, USA',
    'America/Chicago_Little_Rock': '🇺🇸 Little Rock, USA',
    'America/Chicago_Birmingham': '🇺🇸 Birmingham, Alabama, USA',
    'America/Chicago_Mobile': '🇺🇸 Mobile, USA',
    
    // North America - USA - Mountain Time Zone
    'America/Denver': '🇺🇸⛰️ Denver, USA',
    'America/Denver_Phoenix': '🇺🇸 Phoenix, USA',
    'America/Denver_El_Paso': '🇺🇸 El Paso, USA',
    'America/Denver_Albuquerque': '🇺🇸 Albuquerque, USA',
    'America/Denver_Colorado_Springs': '🇺🇸 Colorado Springs, USA',
    'America/Denver_Mesa': '🇺🇸 Mesa, USA',
    'America/Denver_Tucson': '🇺🇸 Tucson, USA',
    'America/Denver_Aurora': '🇺🇸 Aurora, USA',
    'America/Denver_Boise': '🇺🇸 Boise, USA',
    'America/Denver_Salt_Lake_City': '🇺🇸 Salt Lake City, USA',
    'America/Denver_Scottsdale': '🇺🇸 Scottsdale, USA',
    'America/Denver_Glendale': '🇺🇸 Glendale, Arizona, USA',
    'America/Denver_Chandler': '🇺🇸 Chandler, USA',
    'America/Denver_Gilbert': '🇺🇸 Gilbert, USA',
    'America/Denver_Tempe': '🇺🇸 Tempe, USA',
    'America/Denver_Peoria': '🇺🇸 Peoria, Arizona, USA',
    'America/Denver_Surprise': '🇺🇸 Surprise, USA',
    'America/Denver_Lakewood': '🇺🇸 Lakewood, Colorado, USA',
    'America/Denver_Thornton': '🇺🇸 Thornton, USA',
    'America/Denver_Arvada': '🇺🇸 Arvada, USA',
    'America/Denver_Yellowstone': '🇺🇸🦍🐻 Yellowstone National Park, USA',
    
    // North America - USA - Pacific Time Zone
    'America/Los_Angeles': '🇺🇸 Los Angeles, USA',
    'America/Los_Angeles_San_Diego': '🇺🇸 San Diego, USA',
    'America/Los_Angeles_San_Jose': '🇺🇸 San Jose, USA',
    'America/Los_Angeles_San_Francisco': '🇺🇸 San Francisco, USA',
    'America/Los_Angeles_Fresno': '🇺🇸 Fresno, USA',
    'America/Los_Angeles_Sacramento': '🇺🇸 Sacramento, USA',
    'America/Los_Angeles_Long_Beach': '🇺🇸 Long Beach, USA',
    'America/Los_Angeles_Oakland': '🇺🇸 Oakland, USA',
    'America/Los_Angeles_Bakersfield': '🇺🇸 Bakersfield, USA',
    'America/Los_Angeles_Anaheim': '🇺🇸 Anaheim, USA',
    'America/Los_Angeles_Santa_Ana': '🇺🇸 Santa Ana, USA',
    'America/Los_Angeles_Riverside': '🇺🇸 Riverside, USA',
    'America/Los_Angeles_Stockton': '🇺🇸 Stockton, USA',
    'America/Los_Angeles_Irvine': '🇺🇸 Irvine, USA',
    'America/Los_Angeles_Chula_Vista': '🇺🇸 Chula Vista, USA',
    'America/Los_Angeles_Fremont': '🇺🇸 Fremont, USA',
    'America/Los_Angeles_San_Bernardino': '🇺🇸 San Bernardino, USA',
    'America/Los_Angeles_Modesto': '🇺🇸 Modesto, USA',
    'America/Los_Angeles_Fontana': '🇺🇸 Fontana, USA',
    'America/Los_Angeles_Oxnard': '🇺🇸 Oxnard, USA',
    'America/Los_Angeles_Moreno_Valley': '🇺🇸 Moreno Valley, USA',
    'America/Los_Angeles_Huntington_Beach': '🇺🇸 Huntington Beach, USA',
    'America/Los_Angeles_Glendale': '🇺🇸 Glendale, California, USA',
    'America/Los_Angeles_Santa_Clarita': '🇺🇸 Santa Clarita, USA',
    'America/Los_Angeles_Garden_Grove': '🇺🇸 Garden Grove, USA',
    'America/Los_Angeles_Oceanside': '🇺🇸 Oceanside, USA',
    'America/Los_Angeles_Rancho_Cucamonga': '🇺🇸 Rancho Cucamonga, USA',
    'America/Los_Angeles_Ontario': '🇺🇸 Ontario, California, USA',
    'America/Los_Angeles_Lancaster': '🇺🇸 Lancaster, California, USA',
    'America/Los_Angeles_Elk_Grove': '🇺🇸 Elk Grove, USA',
    'America/Los_Angeles_Corona': '🇺🇸 Corona, USA',
    'America/Los_Angeles_Palmdale': '🇺🇸 Palmdale, USA',
    'America/Los_Angeles_Salinas': '🇺🇸 Salinas, USA',
    'America/Los_Angeles_Pomona': '🇺🇸 Pomona, USA',
    'America/Los_Angeles_Hayward': '🇺🇸 Hayward, USA',
    'America/Los_Angeles_Escondido': '🇺🇸 Escondido, USA',
    'America/Los_Angeles_Torrance': '🇺🇸 Torrance, USA',
    'America/Los_Angeles_Sunnyvale': '🇺🇸 Sunnyvale, USA',
    'America/Los_Angeles_Orange': '🇺🇸 Orange, USA',
    'America/Los_Angeles_Fullerton': '🇺🇸 Fullerton, USA',
    'America/Los_Angeles_Pasadena': '🇺🇸 Pasadena, USA',
    'America/Los_Angeles_Thousand_Oaks': '🇺🇸 Thousand Oaks, USA',
    'America/Los_Angeles_Visalia': '🇺🇸 Visalia, USA',
    'America/Los_Angeles_Roseville': '🇺🇸 Roseville, USA',
    'America/Los_Angeles_Concord': '🇺🇸 Concord, USA',
    'America/Los_Angeles_Simi_Valley': '🇺🇸 Simi Valley, USA',
    'America/Los_Angeles_Santa_Rosa': '🇺🇸 Santa Rosa, USA',
    'America/Los_Angeles_Vallejo': '🇺🇸 Vallejo, USA',
    'America/Los_Angeles_Victorville': '🇺🇸 Victorville, USA',
    'America/Los_Angeles_El_Monte': '🇺🇸 El Monte, USA',
    'America/Los_Angeles_Seattle': '🇺🇸 Seattle, USA',
    'America/Los_Angeles_Portland': '🇺🇸 Portland, Oregon, USA',
    'America/Los_Angeles_Las_Vegas': '🇺🇸 Las Vegas, USA',
    'America/Los_Angeles_Spokane': '🇺🇸 Spokane, USA',
    'America/Los_Angeles_Tacoma': '🇺🇸 Tacoma, USA',
    'America/Los_Angeles_Vancouver': '🇺🇸 Vancouver, Washington, USA',
    'America/Los_Angeles_Bellevue': '🇺🇸 Bellevue, USA',
    'America/Los_Angeles_Eugene': '🇺🇸 Eugene, USA',
    'America/Los_Angeles_Salem': '🇺🇸 Salem, Oregon, USA',
    'America/Los_Angeles_Reno': '🇺🇸 Reno, USA',
    'America/Los_Angeles_Henderson': '🇺🇸 Henderson, USA',
    'America/Los_Angeles_North_Las_Vegas': '🇺🇸 North Las Vegas, USA',
    'America/Los_Angeles_Sparks': '🇺🇸 Sparks, USA',
    'America/Los_Angeles_Carson_City': '🇺🇸 Carson City, USA',
    'America/Los_Angeles_Area_51': '🇺🇸🛸 Area 51, Nevada, USA',
    
    // North America - USA - Alaska & Hawaii
    'America/Anchorage': '🇺🇸 Anchorage, Alaska',
    'America/Anchorage_Fairbanks': '🇺🇸 Fairbanks, Alaska',
    'America/Anchorage_Juneau': '🇺🇸 Juneau, Alaska',
    'America/Anchorage_Sitka': '🇺🇸 Sitka, Alaska',
    'America/Anchorage_Ketchikan': '🇺🇸 Ketchikan, Alaska',
    'America/Anchorage_Wasilla': '🇺🇸 Wasilla, Alaska',
    'America/Anchorage_Kenai': '🇺🇸 Kenai, Alaska',
    'America/Anchorage_Kodiak': '🇺🇸 Kodiak, Alaska',
    'America/Anchorage_Bethel': '🇺🇸 Bethel, Alaska',
    'America/Anchorage_Nome': '🇺🇸 Nome, Alaska',
    'America/Anchorage_Barrow': '🇺🇸 Utqiagvik (Barrow), Alaska',
    
    'Pacific/Honolulu': '🇺🇸 Honolulu, Hawaii',
    'Pacific/Honolulu_Hilo': '🇺🇸 Hilo, Hawaii',
    'Pacific/Honolulu_Kailua_Kona': '🇺🇸 Kailua-Kona, Hawaii',
    'Pacific/Honolulu_Kaneohe': '🇺🇸 Kaneohe, Hawaii',
    'Pacific/Honolulu_Waipahu': '🇺🇸 Waipahu, Hawaii',
    'Pacific/Honolulu_Pearl_City': '🇺🇸 Pearl City, Hawaii',
    'Pacific/Honolulu_Haleakala': '🇺🇸 Haleakala, Hawaii',
    'Pacific/Honolulu_Kahului': '🇺🇸 Kahului, Hawaii',
    'Pacific/Honolulu_Kihei': '🇺🇸 Kihei, Hawaii',
    'Pacific/Honolulu_Lihue': '🇺🇸 Lihue, Hawaii',
    
    // North America - USA - Additional States
    'America/Detroit': '🇺🇸 Detroit, Michigan',
    'America/Detroit_Grand_Rapids': '🇺🇸 Grand Rapids, Michigan',
    'America/Detroit_Warren': '🇺🇸 Warren, Michigan',
    'America/Detroit_Sterling_Heights': '🇺🇸 Sterling Heights, Michigan',
    'America/Detroit_Ann_Arbor': '🇺🇸 Ann Arbor, Michigan',
    'America/Detroit_Lansing': '🇺🇸 Lansing, Michigan',
    'America/Detroit_Flint': '🇺🇸 Flint, Michigan',
    'America/Detroit_Dearborn': '🇺🇸 Dearborn, Michigan',
    'America/Detroit_Livonia': '🇺🇸 Livonia, Michigan',
    'America/Detroit_Westland': '🇺🇸 Westland, Michigan',
    
    // North America - Canada
    'America/Toronto': '🇨🇦 Toronto, Canada',
    'America/Vancouver': '🇨🇦 Vancouver, Canada',
    'America/Montreal': '🇨🇦 Montreal, Canada',
    'America/Edmonton': '🇨🇦 Edmonton, Canada',
    'America/Halifax': '🇨🇦 Halifax, Canada',
    'America/Winnipeg': '🇨🇦 Winnipeg, Canada',
    
    // North America - Mexico - Central Time Zone
    'America/Mexico_City': '🇲🇽 Mexico City, Mexico',
    'America/Mexico_City_Guadalajara': '🇲🇽 Guadalajara, Mexico',
    'America/Mexico_City_Puebla': '🇲🇽 Puebla, Mexico',
    'America/Mexico_City_Juarez': '🇲🇽 Ciudad Juárez, Mexico',
    'America/Mexico_City_Leon': '🇲🇽 León, Mexico',
    'America/Mexico_City_Zapopan': '🇲🇽 Zapopan, Mexico',
    'America/Mexico_City_Monterrey': '🇲🇽 Monterrey, Mexico',
    'America/Mexico_City_Nezahualcoyotl': '🇲🇽 Nezahualcóyotl, Mexico',
    'America/Mexico_City_Chihuahua': '🇲🇽 Chihuahua, Mexico',
    'America/Mexico_City_Naucalpan': '🇲🇽 Naucalpan, Mexico',
    'America/Mexico_City_Merida': '🇲🇽 Mérida, Mexico',
    'America/Mexico_City_San_Luis_Potosi': '🇲🇽 San Luis Potosí, Mexico',
    'America/Mexico_City_Aguascalientes': '🇲🇽 Aguascalientes, Mexico',
    'America/Mexico_City_Hermosillo': '🇲🇽 Hermosillo, Mexico',
    'America/Mexico_City_Saltillo': '🇲🇽 Saltillo, Mexico',
    'America/Mexico_City_Mexicali': '🇲🇽 Mexicali, Mexico',
    'America/Mexico_City_Culiacan': '🇲🇽 Culiacán, Mexico',
    'America/Mexico_City_Guadalupe': '🇲🇽 Guadalupe, Mexico',
    'America/Mexico_City_Acapulco': '🇲🇽 Acapulco, Mexico',
    'America/Mexico_City_Tlalnepantla': '🇲🇽 Tlalnepantla, Mexico',
    'America/Mexico_City_Cancun': '🇲🇽 Cancún, Mexico',
    'America/Mexico_City_Santiago_de_Queretaro': '🇲🇽 Santiago de Querétaro, Mexico',
    'America/Mexico_City_Chimalhuacan': '🇲🇽 Chimalhuacán, Mexico',
    'America/Mexico_City_Torreon': '🇲🇽 Torreón, Mexico',
    'America/Mexico_City_Morelia': '🇲🇽 Morelia, Mexico',
    'America/Mexico_City_Reynosa': '🇲🇽 Reynosa, Mexico',
    'America/Mexico_City_Tlaquepaque': '🇲🇽 Tlaquepaque, Mexico',
    'America/Mexico_City_Tuxtla_Gutierrez': '🇲🇽 Tuxtla Gutiérrez, Mexico',
    'America/Mexico_City_Victoria_de_Durango': '🇲🇽 Victoria de Durango, Mexico',
    'America/Mexico_City_Ciudad_Lopez_Mateos': '🇲🇽 Ciudad López Mateos, Mexico',
    'America/Mexico_City_Heroica_Matamoros': '🇲🇽 Heroica Matamoros, Mexico',
    'America/Mexico_City_Veracruz': '🇲🇽 Veracruz, Mexico',
    'America/Mexico_City_Xalapa': '🇲🇽 Xalapa, Mexico',
    'America/Mexico_City_Irapuato': '🇲🇽 Irapuato, Mexico',
    'America/Mexico_City_Ciudad_Obregon': '🇲🇽 Ciudad Obregón, Mexico',
    'America/Mexico_City_Tampico': '🇲🇽 Tampico, Mexico',
    'America/Mexico_City_Nuevo_Laredo': '🇲🇽 Nuevo Laredo, Mexico',
    'America/Mexico_City_Mazatlan': '🇲🇽 Mazatlán, Mexico',
    'America/Mexico_City_Celaya': '🇲🇽 Celaya, Mexico',
    'America/Mexico_City_Toluca': '🇲🇽 Toluca, Mexico',
    'America/Mexico_City_Pachuca': '🇲🇽 Pachuca, Mexico',
    'America/Mexico_City_Gomez_Palacio': '🇲🇽 Gómez Palacio, Mexico',
    'America/Mexico_City_Cuernavaca': '🇲🇽 Cuernavaca, Mexico',
    
    // North America - Mexico - Pacific Time Zone
    'America/Tijuana': '🇲🇽 Tijuana, Mexico',
    'America/Tijuana_Ensenada': '🇲🇽 Ensenada, Mexico',
    'America/Tijuana_Rosarito': '🇲🇽 Rosarito, Mexico',
    'America/Tijuana_Tecate': '🇲🇽 Tecate, Mexico',
    
    // North America - Mexico - Eastern Time Zone  
    'America/Cancun': '🇲🇽 Cancún, Mexico',
    'America/Cancun_Playa_del_Carmen': '🇲🇽 Playa del Carmen, Mexico',
    'America/Cancun_Cozumel': '🇲🇽 Cozumel, Mexico',
    'America/Cancun_Tulum': '🇲🇽 Tulum, Mexico',
    'America/Cancun_Chetumal': '🇲🇽 Chetumal, Mexico',
    
    // Central America & Caribbean
    'America/Guatemala': '🇬🇹 Guatemala City, Guatemala',
    'America/Costa_Rica': '🇨🇷 San José, Costa Rica',
    'America/Panama': '🇵🇦 Panama City, Panama',
    'America/Havana': '🇨🇺 Havana, Cuba',
    'America/Jamaica': '🇯🇲 Kingston, Jamaica',
    'America/Santo_Domingo': '🇩🇴 Santo Domingo, Dominican Republic',
    
    // South America - Brazil
    'America/Sao_Paulo': '🇧🇷 São Paulo, Brazil',
    'America/Sao_Paulo_Rio_de_Janeiro': '🇧🇷🎭 Rio de Janeiro, Brazil',
    'America/Recife': '🇧🇷 Recife, Brazil',
    'America/Salvador': '🇧🇷 Salvador, Brazil',
    'America/Fortaleza': '🇧🇷 Fortaleza, Brazil',
    'America/Belem': '🇧🇷 Belém, Brazil',
    'America/Manaus': '🇧🇷 Manaus, Brazil',
    'America/Porto_Velho': '🇧🇷 Porto Velho, Brazil',
    'America/Cuiaba': '🇧🇷 Cuiabá, Brazil',
    'America/Rio_Branco': '🇧🇷 Rio Branco, Brazil',
    'America/Brasilia': '🇧🇷 Brasília, Brazil',
    'America/Maceio': '🇧🇷 Maceió, Brazil',
    'America/Bahia': '🇧🇷 Salvador (Bahia), Brazil',
    'America/Sao_Paulo_Campinas': '🇧🇷 Campinas, Brazil',
    'America/Sao_Paulo_Santos': '🇧🇷 Santos, Brazil',
    'America/Sao_Paulo_Guarulhos': '🇧🇷 Guarulhos, Brazil',
    
    // South America - Argentina
    'America/Buenos_Aires': '🇦🇷 Buenos Aires, Argentina',
    'America/Argentina/Cordoba': '🇦🇷 Córdoba, Argentina',
    'America/Argentina/Mendoza': '🇦🇷 Mendoza, Argentina',
    'America/Argentina/Rosario': '🇦🇷 Rosario, Argentina',
    'America/Argentina/Tucuman': '🇦🇷 Tucumán, Argentina',
    'America/Argentina/La_Plata': '🇦🇷 La Plata, Argentina',
    'America/Argentina/Salta': '🇦🇷 Salta, Argentina',
    'America/Argentina/San_Juan': '🇦🇷 San Juan, Argentina',
    'America/Argentina/Ushuaia': '🇦🇷 Ushuaia, Argentina',
    
    // South America - Colombia
    'America/Bogota': '🇨🇴 Bogotá, Colombia',
    'America/Bogota_Medellin': '🇨🇴 Medellín, Colombia',
    'America/Bogota_Cali': '🇨🇴 Cali, Colombia',
    'America/Bogota_Barranquilla': '🇨🇴 Barranquilla, Colombia',
    'America/Bogota_Cartagena': '🇨🇴 Cartagena, Colombia',
    'America/Bogota_Bucaramanga': '🇨🇴 Bucaramanga, Colombia',
    
    // South America - Peru
    'America/Lima': '🇵🇪 Lima, Peru',
    'America/Lima_Arequipa': '🇵🇪 Arequipa, Peru',
    'America/Lima_Trujillo': '🇵🇪 Trujillo, Peru',
    'America/Lima_Chiclayo': '🇵🇪 Chiclayo, Peru',
    'America/Lima_Cusco': '🇵🇪 Cusco, Peru',
    'America/Lima_Iquitos': '🇵🇪 Iquitos, Peru',
    
    // South America - Chile
    'America/Santiago': '🇨🇱 Santiago, Chile',
    'America/Santiago_Valparaiso': '🇨🇱 Valparaíso, Chile',
    'America/Santiago_Concepcion': '🇨🇱 Concepción, Chile',
    'America/Santiago_Antofagasta': '🇨🇱 Antofagasta, Chile',
    'America/Santiago_Vina_del_Mar': '🇨🇱 Viña del Mar, Chile',
    'Pacific/Easter': '🇨🇱 Easter Island, Chile',
    
    // South America - Venezuela
    'America/Caracas': 'Caracas, Venezuela',
    'America/Caracas_Maracaibo': 'Maracaibo, Venezuela',
    'America/Caracas_Valencia': 'Valencia, Venezuela',
    'America/Caracas_Barquisimeto': 'Barquisimeto, Venezuela',
    'America/Caracas_Maracay': 'Maracay, Venezuela',
    
    // South America - Ecuador
    'America/Quito': 'Quito, Ecuador',
    'America/Guayaquil': 'Guayaquil, Ecuador',
    'America/Quito_Cuenca': 'Cuenca, Ecuador',
    'Pacific/Galapagos': 'Galápagos Islands, Ecuador',
    
    // South America - Bolivia
    'America/La_Paz': 'La Paz, Bolivia',
    'America/La_Paz_Santa_Cruz': 'Santa Cruz, Bolivia',
    'America/La_Paz_Cochabamba': 'Cochabamba, Bolivia',
    'America/La_Paz_Sucre': 'Sucre, Bolivia',
    
    // South America - Uruguay
    'America/Montevideo': 'Montevideo, Uruguay',
    'America/Montevideo_Punta': 'Punta del Este, Uruguay',
    'America/Montevideo_Salto': 'Salto, Uruguay',
    
    // South America - Paraguay
    'America/Asuncion': 'Asunción, Paraguay',
    'America/Asuncion_Ciudad': 'Ciudad del Este, Paraguay',
    
    // South America - Guyana, Suriname, French Guiana
    'America/Guyana': 'Georgetown, Guyana',
    'America/Paramaribo': 'Paramaribo, Suriname',
    'America/Cayenne': 'Cayenne, French Guiana',
    
    // Europe - United Kingdom & Ireland
    'Europe/London': '💂 London, UK',
    'Europe/London_Manchester': '🇬🇧 Manchester, UK',
    'Europe/London_Birmingham': '🇬🇧 Birmingham, UK',
    'Europe/London_Leeds': '🇬🇧 Leeds, UK',
    'Europe/London_Glasgow': '🏴󠁧󠁢󠁳󠁣󠁴󠁿 Glasgow, Scotland',
    'Europe/London_Sheffield': 'Sheffield, UK',
    'Europe/London_Bradford': 'Bradford, UK',
    'Europe/London_Liverpool': 'Liverpool, UK',
    'Europe/London_Edinburgh': 'Edinburgh, UK',
    'Europe/London_Bristol': 'Bristol, UK',
    'Europe/London_Cardiff': 'Cardiff, UK',
    'Europe/London_Belfast': 'Belfast, UK',
    'Europe/London_Newcastle': 'Newcastle, UK',
    'Europe/London_Nottingham': 'Nottingham, UK',
    'Europe/London_Leicester': 'Leicester, UK',
    'Europe/London_Coventry': 'Coventry, UK',
    'Europe/London_Hull': 'Hull, UK',
    'Europe/London_Plymouth': 'Plymouth, UK',
    'Europe/London_Stoke': 'Stoke-on-Trent, UK',
    'Europe/London_Wolverhampton': 'Wolverhampton, UK',
    'Europe/London_Derby': 'Derby, UK',
    'Europe/London_Southampton': 'Southampton, UK',
    'Europe/London_Portsmouth': 'Portsmouth, UK',
    'Europe/London_Brighton': 'Brighton, UK',
    'Europe/London_Aberdeen': 'Aberdeen, UK',
    'Europe/London_Swansea': 'Swansea, UK',
    'Europe/Dublin': 'Dublin, Ireland',
    'Europe/Dublin_Cork': 'Cork, Ireland',
    'Europe/Dublin_Limerick': 'Limerick, Ireland',
    'Europe/Dublin_Galway': 'Galway, Ireland',
    'Europe/Dublin_Waterford': 'Waterford, Ireland',
    
    // Europe - France
    'Europe/Paris': '🗼 Paris, France',
    'Europe/Paris_Marseille': '🇫🇷 Marseille, France',
    'Europe/Paris_Lyon': '🇫🇷 Lyon, France',
    'Europe/Paris_Toulouse': '🇫🇷 Toulouse, France',
    'Europe/Paris_Nice': '🇫🇷 Nice, France',
    'Europe/Paris_Nantes': '🇫🇷 Nantes, France',
    'Europe/Paris_Montpellier': '🇫🇷 Montpellier, France',
    'Europe/Paris_Strasbourg': '🇫🇷 Strasbourg, France',
    'Europe/Paris_Bordeaux': '🇫🇷 Bordeaux, France',
    'Europe/Paris_Lille': '🇫🇷 Lille, France',
    'Europe/Paris_Rennes': '🇫🇷 Rennes, France',
    'Europe/Paris_Reims': '🇫🇷 Reims, France',
    'Europe/Paris_Saint_Etienne': '🇫🇷 Saint-Étienne, France',
    'Europe/Paris_Toulon': '🇫🇷 Toulon, France',
    'Europe/Paris_Grenoble': '🇫🇷 Grenoble, France',
    'Europe/Paris_Dijon': '🇫🇷 Dijon, France',
    'Europe/Paris_Angers': '🇫🇷 Angers, France',
    'Europe/Paris_Nimes': '🇫🇷 Nîmes, France',
    'Europe/Paris_Villeurbanne': '🇫🇷 Villeurbanne, France',
    'Europe/Paris_Cannes': '🇫🇷 Cannes, France',
    
    // Europe - Microstates
    'Europe/Monaco': '🇲🇨 Monaco',
    'Europe/Andorra': '🇦🇩 Andorra la Vella, Andorra',
    'Europe/San_Marino': '🇸🇲 San Marino',
    'Europe/Vatican': '🇻🇦 Vatican City',
    'Europe/Malta': '🇲🇹 Valletta, Malta',
    'Europe/Malta_Sliema': '🇲🇹 Sliema, Malta',
    'Europe/Malta_Birkirkara': '🇲🇹 Birkirkara, Malta',
    'Europe/Malta_Mosta': '🇲🇹 Mosta, Malta',
    'Europe/Malta_Qormi': '🇲🇹 Qormi, Malta',
    'Europe/Malta_Zabbar': '🇲🇹 Żabbar, Malta',
    'Europe/Malta_San_Pawl': '🇲🇹 San Pawl il-Baħar, Malta',
    'Europe/Malta_San_Gwann': '🇲🇹 San Ġwann, Malta',
    'Europe/Malta_Naxxar': '🇲🇹 Naxxar, Malta',
    'Europe/Malta_Fgura': '🇲🇹 Fgura, Malta',
    'Europe/Malta_Zejtun': '🇲🇹 Żejtun, Malta',
    
    // Europe - Germany
    'Europe/Berlin': 'Berlin, Germany',
    'Europe/Berlin_Hamburg': 'Hamburg, Germany',
    'Europe/Berlin_Munich': 'Munich, Germany',
    'Europe/Berlin_Cologne': 'Cologne, Germany',
    'Europe/Berlin_Frankfurt': 'Frankfurt am Main, Germany',
    'Europe/Berlin_Stuttgart': 'Stuttgart, Germany',
    'Europe/Berlin_Dusseldorf': 'Düsseldorf, Germany',
    'Europe/Berlin_Dortmund': 'Dortmund, Germany',
    'Europe/Berlin_Essen': 'Essen, Germany',
    'Europe/Berlin_Leipzig': 'Leipzig, Germany',
    'Europe/Berlin_Bremen': 'Bremen, Germany',
    'Europe/Berlin_Dresden': 'Dresden, Germany',
    'Europe/Berlin_Hannover': 'Hannover, Germany',
    'Europe/Berlin_Nuremberg': 'Nuremberg, Germany',
    'Europe/Berlin_Duisburg': 'Duisburg, Germany',
    'Europe/Berlin_Bochum': 'Bochum, Germany',
    'Europe/Berlin_Wuppertal': 'Wuppertal, Germany',
    'Europe/Berlin_Bielefeld': 'Bielefeld, Germany',
    'Europe/Berlin_Bonn': 'Bonn, Germany',
    'Europe/Berlin_Mannheim': 'Mannheim, Germany',
    'Europe/Berlin_Karlsruhe': 'Karlsruhe, Germany',
    'Europe/Berlin_Augsburg': 'Augsburg, Germany',
    'Europe/Berlin_Wiesbaden': 'Wiesbaden, Germany',
    'Europe/Berlin_Gelsenkirchen': 'Gelsenkirchen, Germany',
    'Europe/Berlin_Aachen': 'Aachen, Germany',
    
    // Europe - Italy
    'Europe/Rome': '🇮🇹🏛️🏟 Rome, Italy',
    'Europe/Rome_Milan': '🇮🇹💼 Milan, Italy',
    'Europe/Rome_Naples': '🇮🇹🍕 Naples, Italy',
    'Europe/Rome_Turin': '🇮🇹🚣🐂 Turin, Italy',
    'Europe/Rome_Palermo': '🇮🇹 Palermo, Italy',
    'Europe/Rome_Genoa': '🇮🇹 Genoa, Italy',
    'Europe/Rome_Bologna': '🇮🇹 Bologna, Italy',
    'Europe/Rome_Florence': '🇮🇹 Florence, Italy',
    'Europe/Rome_Bari': '🇮🇹 Bari, Italy',
    'Europe/Rome_Catania': '🇮🇹🌋 Catania, Italy',
    'Europe/Rome_Venice': '🇮🇹🛶🎭 Venice, Italy',
    'Europe/Rome_Verona': '🇮🇹🏟 Verona, Italy',
    'Europe/Rome_Messina': '🇮🇹 Messina, Italy',
    'Europe/Rome_Padua': '🇮🇹 Padua, Italy',
    'Europe/Rome_Trieste': '🇮🇹 Trieste, Italy',
    'Europe/Rome_Taranto': '🇮🇹 Taranto, Italy',
    'Europe/Rome_Brescia': '🇮🇹 Brescia, Italy',
    'Europe/Rome_Prato': '🇮🇹 Prato, Italy',
    'Europe/Rome_Reggio_Calabria': '🇮🇹 Reggio Calabria, Italy',
    'Europe/Rome_Modena': '🇮🇹 Modena, Italy',
    'Europe/Rome_Reggio_Emilia': '🇮🇹 Reggio Emilia, Italy',
    'Europe/Rome_Perugia': '🇮🇹 Perugia, Italy',
    'Europe/Rome_Ravenna': '🇮🇹 Ravenna, Italy',
    'Europe/Rome_Livorno': '🇮🇹 Livorno, Italy',
    'Europe/Rome_Cagliari': '🇮🇹 Cagliari, Italy',
    'Europe/Rome_Foggia': '🇮🇹 Foggia, Italy',
    'Europe/Rome_Rimini': '🇮🇹🪼 Rimini, Italy',
    'Europe/Rome_Salerno': '🇮🇹 Salerno, Italy',
    'Europe/Rome_Ferrara': '🇮🇹 Ferrara, Italy',
    'Europe/Rome_Sassari': '🇮🇹 Sassari, Italy',
    
    // Europe - Spain
    'Europe/Madrid': '🇪🇸🐂 Madrid, Spain',
    'Europe/Madrid_Barcelona': '🇪🇸 Barcelona, Spain',
    'Europe/Madrid_Valencia': '🇪🇸 Valencia, Spain',
    'Europe/Madrid_Seville': '🇪🇸💃🏽 Seville, Spain',
    'Europe/Madrid_Zaragoza': '🇪🇸🏰 Zaragoza, Spain',
    'Europe/Madrid_Malaga': '🇪🇸🍹 Málaga, Spain',
    'Europe/Madrid_Murcia': '🇪🇸 Murcia, Spain',
    'Europe/Madrid_Palma': '🇪🇸 Palma, Spain',
    'Europe/Madrid_Las_Palmas': '🇪🇸 Las Palmas, Spain',
    'Europe/Madrid_Bilbao': '🇪🇸 Bilbao, Spain',
    'Europe/Madrid_Alicante': '🇪🇸 Alicante, Spain',
    'Europe/Madrid_Cordoba': '🇪🇸 Córdoba, Spain',
    'Europe/Madrid_Valladolid': '🇪🇸 Valladolid, Spain',
    'Europe/Madrid_Vigo': '🇪🇸 Vigo, Spain',
    'Europe/Madrid_Gijon': '🇪🇸 Gijón, Spain',
    'Europe/Madrid_Hospitalet': '🇪🇸 L\'Hospitalet de Llobregat, Spain',
    'Europe/Madrid_Vitoria': '🇪🇸 Vitoria-Gasteiz, Spain',
    'Europe/Madrid_La_Coruna': '🇪🇸 A Coruña, Spain',
    'Europe/Madrid_Granada': '🇪🇸 Granada, Spain',
    'Europe/Madrid_Elche': '🇪🇸 Elche, Spain',
    'Europe/Madrid_Oviedo': '🇪🇸 Oviedo, Spain',
    'Europe/Madrid_Badalona': '🇪🇸 Badalona, Spain',
    'Europe/Madrid_Cartagena': '🇪🇸 Cartagena, Spain',
    'Europe/Madrid_Terrassa': '🇪🇸 Terrassa, Spain',
    'Europe/Madrid_Jerez': '🇪🇸 Jerez de la Frontera, Spain',
    'Europe/Madrid_Sabadell': '🇪🇸 Sabadell, Spain',
    'Europe/Madrid_Santa_Cruz': '🇪🇸 Santa Cruz de Tenerife, Spain',
    
    // Canary Islands - Las Palmas Province
    'Atlantic/Canary': '🇮🇨 Las Palmas de Gran Canaria, Canary Islands',
    'Atlantic/Canary_Telde': '🇮🇨 Telde, Gran Canaria',
    'Atlantic/Canary_Santa_Lucia': '🇮🇨 Santa Lucía de Tirajana, Gran Canaria',
    'Atlantic/Canary_Arucas': '🇮🇨 Arucas, Gran Canaria',
    'Atlantic/Canary_Aguimes': '🇮🇨 Agüimes, Gran Canaria',
    'Atlantic/Canary_Ingenio': '🇮🇨 Ingenio, Gran Canaria',
    'Atlantic/Canary_Galdar': '🇮🇨 Gáldar, Gran Canaria',
    'Atlantic/Canary_Maspalomas': '🇮🇨 Maspalomas, Gran Canaria',
    'Atlantic/Canary_Playa_del_Ingles': '🇮🇨 Playa del Inglés, Gran Canaria',
    'Atlantic/Canary_Puerto_Rico': '🇮🇨 Puerto Rico, Gran Canaria',
    'Atlantic/Canary_Mogan': '🇮🇨 Mogán, Gran Canaria',
    'Atlantic/Canary_Vecindario': '🇮🇨 Vecindario, Gran Canaria',
    
    // Canary Islands - Fuerteventura
    'Atlantic/Canary_Puerto_del_Rosario': '🇮🇨 Puerto del Rosario, Fuerteventura',
    'Atlantic/Canary_Corralejo': '🇮🇨 Corralejo, Fuerteventura',
    'Atlantic/Canary_Morro_Jable': '🇮🇨 Morro Jable, Fuerteventura',
    'Atlantic/Canary_Costa_Calma': '🇮🇨 Costa Calma, Fuerteventura',
    'Atlantic/Canary_Caleta_de_Fuste': '🇮🇨 Caleta de Fuste, Fuerteventura',
    'Atlantic/Canary_Antigua': '🇮🇨 Antigua, Fuerteventura',
    
    // Canary Islands - Lanzarote
    'Atlantic/Canary_Arrecife': '🇮🇨 Arrecife, Lanzarote',
    'Atlantic/Canary_Playa_Blanca': '🇮🇨 Playa Blanca, Lanzarote',
    'Atlantic/Canary_Puerto_del_Carmen': '🇮🇨 Puerto del Carmen, Lanzarote',
    'Atlantic/Canary_Costa_Teguise': '🇮🇨 Costa Teguise, Lanzarote',
    'Atlantic/Canary_Haria': '🇮🇨 Haría, Lanzarote',
    'Atlantic/Canary_Teguise': '🇮🇨 Teguise, Lanzarote',
    'Atlantic/Canary_Tinajo': '🇮🇨 Tinajo, Lanzarote',
    
    // Canary Islands - Santa Cruz de Tenerife Province - Tenerife
    'Atlantic/Canary_Santa_Cruz_Tenerife': '🇮🇨 Santa Cruz de Tenerife, Tenerife',
    'Atlantic/Canary_San_Cristobal': '🇮🇨 San Cristóbal de La Laguna, Tenerife',
    'Atlantic/Canary_Arona': '🇮🇨 Arona, Tenerife',
    'Atlantic/Canary_Adeje': '🇮🇨 Adeje, Tenerife',
    'Atlantic/Canary_Granadilla': '🇮🇨 Granadilla de Abona, Tenerife',
    'Atlantic/Canary_Puerto_de_la_Cruz': '🇮🇨 Puerto de la Cruz, Tenerife',
    'Atlantic/Canary_Los_Realejos': '🇮🇨 Los Realejos, Tenerife',
    'Atlantic/Canary_Candelaria': '🇮🇨 Candelaria, Tenerife',
    'Atlantic/Canary_Guimar': '🇮🇨 Güímar, Tenerife',
    'Atlantic/Canary_Icod_de_los_Vinos': '🇮🇨 Icod de los Vinos, Tenerife',
    'Atlantic/Canary_Los_Cristianos': '🇮🇨 Los Cristianos, Tenerife',
    'Atlantic/Canary_Playa_de_las_Americas': '🇮🇨 Playa de las Américas, Tenerife',
    'Atlantic/Canary_Costa_Adeje': '🇮🇨 Costa Adeje, Tenerife',
    
    // Canary Islands - La Palma
    'Atlantic/Canary_Santa_Cruz_Palma': '🇮🇨 Santa Cruz de La Palma, La Palma',
    'Atlantic/Canary_Los_Llanos': '🇮🇨 Los Llanos de Aridane, La Palma',
    'Atlantic/Canary_Brena_Alta': '🇮🇨 Breña Alta, La Palma',
    'Atlantic/Canary_Brena_Baja': '🇮🇨 Breña Baja, La Palma',
    'Atlantic/Canary_El_Paso': '🇮🇨 El Paso, La Palma',
    'Atlantic/Canary_Tazacorte': '🇮🇨 Tazacorte, La Palma',
    
    // Canary Islands - La Gomera
    'Atlantic/Canary_San_Sebastian': '🇮🇨 San Sebastián de La Gomera, La Gomera',
    'Atlantic/Canary_Playa_Santiago': '🇮🇨 Playa Santiago, La Gomera',
    'Atlantic/Canary_Valle_Gran_Rey': '🇮🇨 Valle Gran Rey, La Gomera',
    'Atlantic/Canary_Vallehermoso': '🇮🇨 Vallehermoso, La Gomera',
    
    // Canary Islands - El Hierro
    'Atlantic/Canary_Valverde': '🇮🇨 Valverde, El Hierro',
    'Atlantic/Canary_La_Restinga': '🇮🇨 La Restinga, El Hierro',
    'Atlantic/Canary_Frontera': '🇮🇨 Frontera, El Hierro',
    
    // Europe - Netherlands
    'Europe/Amsterdam': 'Amsterdam, Netherlands',
    'Europe/Amsterdam_Rotterdam': 'Rotterdam, Netherlands',
    'Europe/Amsterdam_The_Hague': 'The Hague, Netherlands',
    'Europe/Amsterdam_Utrecht': 'Utrecht, Netherlands',
    'Europe/Amsterdam_Eindhoven': 'Eindhoven, Netherlands',
    'Europe/Amsterdam_Tilburg': 'Tilburg, Netherlands',
    'Europe/Amsterdam_Groningen': 'Groningen, Netherlands',
    'Europe/Amsterdam_Almere': 'Almere, Netherlands',
    'Europe/Amsterdam_Breda': 'Breda, Netherlands',
    'Europe/Amsterdam_Nijmegen': 'Nijmegen, Netherlands',
    'Europe/Amsterdam_Enschede': 'Enschede, Netherlands',
    'Europe/Amsterdam_Haarlem': 'Haarlem, Netherlands',
    'Europe/Amsterdam_Arnhem': 'Arnhem, Netherlands',
    'Europe/Amsterdam_Zaanstad': 'Zaanstad, Netherlands',
    'Europe/Amsterdam_Haarlemmermeer': 'Haarlemmermeer, Netherlands',
    
    // Europe - Belgium
    'Europe/Brussels': '🇧🇪🏰🏢🍺🍫 Brussels, Belgium',
    'Europe/Brussels_Antwerp': '🇧🇪💎💍 Antwerp, Belgium',
    'Europe/Brussels_Ghent': '🇧🇪 Ghent, Belgium',
    'Europe/Brussels_Charleroi': '🇧🇪 Charleroi, Belgium',
    'Europe/Brussels_Liege': '🇧🇪 Liège, Belgium',
    'Europe/Brussels_Bruges': '🇧🇪 Bruges, Belgium',
    'Europe/Brussels_Namur': '🇧🇪 Namur, Belgium',
    'Europe/Brussels_Leuven': '🇧🇪 Leuven, Belgium',
    'Europe/Brussels_Mons': '🇧🇪 Mons, Belgium',
    'Europe/Brussels_Aalst': '🇧🇪 Aalst, Belgium',
    'Europe/Brussels_La_Louviere': '🇧🇪 La Louvière, Belgium',
    'Europe/Brussels_Kortrijk': '🇧🇪 Kortrijk, Belgium',
    'Europe/Brussels_Hasselt': '🇧🇪 Hasselt, Belgium',
    'Europe/Brussels_Sint_Niklaas': '🇧🇪 Sint-Niklaas, Belgium',
    'Europe/Brussels_Ostend': '🇧🇪 Ostend, Belgium',
    
    // Europe - Switzerland
    'Europe/Zurich': '🇨🇭🏞️🏔️ Zurich, Switzerland',
    'Europe/Zurich_Geneva': '🇨🇭 Geneva, Switzerland',
    'Europe/Zurich_Basel': '🇨🇭 Basel, Switzerland',
    'Europe/Zurich_Lausanne': '🇨🇭 Lausanne, Switzerland',
    'Europe/Zurich_Bern': '🇨🇭 Bern, Switzerland',
    'Europe/Zurich_Winterthur': '🇨🇭 Winterthur, Switzerland',
    'Europe/Zurich_Lucerne': '🇨🇭 Lucerne, Switzerland',
    'Europe/Zurich_St_Gallen': '🇨🇭 St. Gallen, Switzerland',
    'Europe/Zurich_Lugano': '🇨🇭🏊🏻 Lugano, Switzerland',
    'Europe/Zurich_Biel': '🇨🇭 Biel/Bienne, Switzerland',
    'Europe/Zurich_Thun': '🇨🇭 Thun, Switzerland',
    'Europe/Zurich_Koniz': '🇨🇭 Köniz, Switzerland',
    'Europe/Zurich_La_Chaux': '🇨🇭 La Chaux-de-Fonds, Switzerland',
    'Europe/Zurich_Schaffhausen': '🇨🇭 Schaffhausen, Switzerland',
    'Europe/Zurich_Fribourg': '🇨🇭 Fribourg, Switzerland',
    
    // Europe - Austria
    'Europe/Vienna': 'Vienna, Austria',
    'Europe/Vienna_Graz': 'Graz, Austria',
    'Europe/Vienna_Linz': 'Linz, Austria',
    'Europe/Vienna_Salzburg': 'Salzburg, Austria',
    'Europe/Vienna_Innsbruck': 'Innsbruck, Austria',
    'Europe/Vienna_Klagenfurt': 'Klagenfurt, Austria',
    'Europe/Vienna_Villach': 'Villach, Austria',
    'Europe/Vienna_Wels': 'Wels, Austria',
    'Europe/Vienna_Sankt_Polten': 'Sankt Pölten, Austria',
    'Europe/Vienna_Dornbirn': 'Dornbirn, Austria',
    'Europe/Vienna_Wiener_Neustadt': 'Wiener Neustadt, Austria',
    'Europe/Vienna_Steyr': 'Steyr, Austria',
    'Europe/Vienna_Feldkirch': 'Feldkirch, Austria',
    'Europe/Vienna_Bregenz': 'Bregenz, Austria',
    'Europe/Vienna_Leonding': 'Leonding, Austria',
    
    // Europe - Portugal
    'Europe/Lisbon': 'Lisbon, Portugal',
    'Europe/Lisbon_Porto': 'Porto, Portugal',
    'Europe/Lisbon_Amadora': 'Amadora, Portugal',
    'Europe/Lisbon_Braga': 'Braga, Portugal',
    'Europe/Lisbon_Setubal': 'Setúbal, Portugal',
    'Europe/Lisbon_Coimbra': 'Coimbra, Portugal',
    'Europe/Lisbon_Funchal': 'Funchal, Portugal',
    'Europe/Lisbon_Almada': 'Almada, Portugal',
    'Europe/Lisbon_Agualva_Cacem': 'Agualva-Cacém, Portugal',
    'Europe/Lisbon_Queluz': 'Queluz, Portugal',
    'Europe/Lisbon_Rio_Tinto': 'Rio Tinto, Portugal',
    'Europe/Lisbon_Odivelas': 'Odivelas, Portugal',
    'Europe/Lisbon_Aveiro': 'Aveiro, Portugal',
    'Europe/Lisbon_Amora': 'Amora, Portugal',
    'Europe/Lisbon_Corroios': 'Corroios, Portugal',
    'Atlantic/Azores': '🇵🇹 Azores, Portugal',
    
    // Europe - Nordic Countries - Norway
    'Europe/Oslo': 'Oslo, Norway',
    'Europe/Oslo_Bergen': 'Bergen, Norway',
    'Europe/Oslo_Trondheim': 'Trondheim, Norway',
    'Europe/Oslo_Stavanger': 'Stavanger, Norway',
    'Europe/Oslo_Baerum': 'Bærum, Norway',
    'Europe/Oslo_Kristiansand': 'Kristiansand, Norway',
    'Europe/Oslo_Fredrikstad': 'Fredrikstad, Norway',
    'Europe/Oslo_Sandnes': 'Sandnes, Norway',
    'Europe/Oslo_Tromsø': 'Tromsø, Norway',
    'Europe/Oslo_Sarpsborg': 'Sarpsborg, Norway',
    'Europe/Oslo_Skien': 'Skien, Norway',
    'Europe/Oslo_Ålesund': 'Ålesund, Norway',
    'Europe/Oslo_Sandefjord': 'Sandefjord, Norway',
    'Europe/Oslo_Haugesund': 'Haugesund, Norway',
    'Europe/Oslo_Tønsberg': 'Tønsberg, Norway',
    
    // Europe - Nordic Countries - Sweden
    'Europe/Stockholm': 'Stockholm, Sweden',
    'Europe/Stockholm_Gothenburg': 'Gothenburg, Sweden',
    'Europe/Stockholm_Malmo': 'Malmö, Sweden',
    'Europe/Stockholm_Uppsala': 'Uppsala, Sweden',
    'Europe/Stockholm_Sollentuna': 'Sollentuna, Sweden',
    'Europe/Stockholm_Vasteras': 'Västerås, Sweden',
    'Europe/Stockholm_Orebro': 'Örebro, Sweden',
    'Europe/Stockholm_Linkoping': 'Linköping, Sweden',
    'Europe/Stockholm_Helsingborg': 'Helsingborg, Sweden',
    'Europe/Stockholm_Jonkoping': 'Jönköping, Sweden',
    'Europe/Stockholm_Norrkoping': 'Norrköping, Sweden',
    'Europe/Stockholm_Lund': 'Lund, Sweden',
    'Europe/Stockholm_Umea': 'Umeå, Sweden',
    'Europe/Stockholm_Gavle': 'Gävle, Sweden',
    'Europe/Stockholm_Boras': 'Borås, Sweden',
    
    // Europe - Nordic Countries - Denmark
    'Europe/Copenhagen': 'Copenhagen, Denmark',
    'Europe/Copenhagen_Aarhus': 'Aarhus, Denmark',
    'Europe/Copenhagen_Odense': 'Odense, Denmark',
    'Europe/Copenhagen_Aalborg': 'Aalborg, Denmark',
    'Europe/Copenhagen_Esbjerg': 'Esbjerg, Denmark',
    'Europe/Copenhagen_Randers': 'Randers, Denmark',
    'Europe/Copenhagen_Kolding': 'Kolding, Denmark',
    'Europe/Copenhagen_Horsens': 'Horsens, Denmark',
    'Europe/Copenhagen_Vejle': 'Vejle, Denmark',
    'Europe/Copenhagen_Roskilde': 'Roskilde, Denmark',
    'Europe/Copenhagen_Herning': 'Herning, Denmark',
    'Europe/Copenhagen_Silkeborg': 'Silkeborg, Denmark',
    'Europe/Copenhagen_Naestved': 'Næstved, Denmark',
    'Europe/Copenhagen_Fredericia': 'Fredericia, Denmark',
    'Europe/Copenhagen_Viborg': 'Viborg, Denmark',
    
    // Europe - Nordic Countries - Finland
    'Europe/Helsinki': 'Helsinki, Finland',
    'Europe/Helsinki_Espoo': 'Espoo, Finland',
    'Europe/Helsinki_Tampere': 'Tampere, Finland',
    'Europe/Helsinki_Vantaa': 'Vantaa, Finland',
    'Europe/Helsinki_Oulu': 'Oulu, Finland',
    'Europe/Helsinki_Turku': 'Turku, Finland',
    'Europe/Helsinki_Jyvaskyla': 'Jyväskylä, Finland',
    'Europe/Helsinki_Lahti': 'Lahti, Finland',
    'Europe/Helsinki_Kuopio': 'Kuopio, Finland',
    'Europe/Helsinki_Pori': 'Pori, Finland',
    'Europe/Helsinki_Joensuu': 'Joensuu, Finland',
    'Europe/Helsinki_Lappeenranta': 'Lappeenranta, Finland',
    'Europe/Helsinki_Hameenlinna': 'Hämeenlinna, Finland',
    'Europe/Helsinki_Vaasa': 'Vaasa, Finland',
    'Europe/Helsinki_Seinajoki': 'Seinäjoki, Finland',
    
    // Europe - Nordic Countries - Iceland
    'Atlantic/Reykjavik': 'Reykjavik, Iceland',
    'Atlantic/Reykjavik_Kopavogur': 'Kópavogur, Iceland',
    'Atlantic/Reykjavik_Hafnarfjordur': 'Hafnarfjörður, Iceland',
    'Atlantic/Reykjavik_Akureyri': 'Akureyri, Iceland',
    'Atlantic/Reykjavik_Reykjanesbaer': 'Reykjanesbær, Iceland',
    'Atlantic/Reykjavik_Gardabaer': 'Garðabær, Iceland',
    'Atlantic/Reykjavik_Mosfellsbaer': 'Mosfellsbær, Iceland',
    'Atlantic/Reykjavik_Arborg': 'Árborg, Iceland',
    'Atlantic/Reykjavik_Akranes': 'Akranes, Iceland',
    'Atlantic/Reykjavik_Fjardarbyggd': 'Fjarðabyggð, Iceland',
    
    // Europe - Central & Eastern Europe - Poland
    'Europe/Warsaw': 'Warsaw, Poland',
    'Europe/Warsaw_Krakow': 'Kraków, Poland',
    'Europe/Warsaw_Lodz': 'Łódź, Poland',
    'Europe/Warsaw_Wroclaw': 'Wrocław, Poland',
    'Europe/Warsaw_Poznan': 'Poznań, Poland',
    'Europe/Warsaw_Gdansk': 'Gdańsk, Poland',
    'Europe/Warsaw_Szczecin': 'Szczecin, Poland',
    'Europe/Warsaw_Bydgoszcz': 'Bydgoszcz, Poland',
    'Europe/Warsaw_Lublin': 'Lublin, Poland',
    'Europe/Warsaw_Katowice': 'Katowice, Poland',
    'Europe/Warsaw_Bialystok': 'Białystok, Poland',
    'Europe/Warsaw_Gdynia': 'Gdynia, Poland',
    'Europe/Warsaw_Czestochowa': 'Częstochowa, Poland',
    'Europe/Warsaw_Radom': 'Radom, Poland',
    'Europe/Warsaw_Sosnowiec': 'Sosnowiec, Poland',
    
    // Europe - Central & Eastern Europe - Czech Republic
    'Europe/Prague': 'Prague, Czech Republic',
    'Europe/Prague_Brno': 'Brno, Czech Republic',
    'Europe/Prague_Ostrava': 'Ostrava, Czech Republic',
    'Europe/Prague_Plzen': 'Plzeň, Czech Republic',
    'Europe/Prague_Liberec': 'Liberec, Czech Republic',
    'Europe/Prague_Olomouc': 'Olomouc, Czech Republic',
    'Europe/Prague_Usti_nad_Labem': 'Ústí nad Labem, Czech Republic',
    'Europe/Prague_Hradec_Kralove': 'Hradec Králové, Czech Republic',
    'Europe/Prague_Ceske_Budejovice': 'České Budějovice, Czech Republic',
    'Europe/Prague_Pardubice': 'Pardubice, Czech Republic',
    'Europe/Prague_Zlin': 'Zlín, Czech Republic',
    'Europe/Prague_Havirov': 'Havířov, Czech Republic',
    'Europe/Prague_Kladno': 'Kladno, Czech Republic',
    'Europe/Prague_Most': 'Most, Czech Republic',
    'Europe/Prague_Opava': 'Opava, Czech Republic',
    
    // Europe - Central & Eastern Europe - Hungary
    'Europe/Budapest': 'Budapest, Hungary',
    'Europe/Budapest_Debrecen': 'Debrecen, Hungary',
    'Europe/Budapest_Szeged': 'Szeged, Hungary',
    'Europe/Budapest_Miskolc': 'Miskolc, Hungary',
    'Europe/Budapest_Pecs': 'Pécs, Hungary',
    'Europe/Budapest_Gyor': 'Győr, Hungary',
    'Europe/Budapest_Nyiregyhaza': 'Nyíregyháza, Hungary',
    'Europe/Budapest_Kecskemet': 'Kecskemét, Hungary',
    'Europe/Budapest_Szekesfehervar': 'Székesfehérvár, Hungary',
    'Europe/Budapest_Szombathely': 'Szombathely, Hungary',
    'Europe/Budapest_Szolnok': 'Szolnok, Hungary',
    'Europe/Budapest_Tatabanya': 'Tatabánya, Hungary',
    'Europe/Budapest_Kaposvar': 'Kaposvár, Hungary',
    'Europe/Budapest_Bekes': 'Békéscsaba, Hungary',
    'Europe/Budapest_Zalaegerszeg': 'Zalaegerszeg, Hungary',
    
    // Europe - Central & Eastern Europe - Slovakia
    'Europe/Bratislava': 'Bratislava, Slovakia',
    'Europe/Bratislava_Kosice': 'Košice, Slovakia',
    'Europe/Bratislava_Presov': 'Prešov, Slovakia',
    'Europe/Bratislava_Zilina': 'Žilina, Slovakia',
    'Europe/Bratislava_Banska_Bystrica': 'Banská Bystrica, Slovakia',
    'Europe/Bratislava_Nitra': 'Nitra, Slovakia',
    'Europe/Bratislava_Trnava': 'Trnava, Slovakia',
    'Europe/Bratislava_Trencin': 'Trenčín, Slovakia',
    'Europe/Bratislava_Martin': 'Martin, Slovakia',
    'Europe/Bratislava_Poprad': 'Poprad, Slovakia',
    'Europe/Bratislava_Prievidza': 'Prievidza, Slovakia',
    'Europe/Bratislava_Zvolen': 'Zvolen, Slovakia',
    'Europe/Bratislava_Nove_Zamky': 'Nové Zámky, Slovakia',
    'Europe/Bratislava_Michalovce': 'Michalovce, Slovakia',
    'Europe/Bratislava_Spisska_Nova_Ves': 'Spišská Nová Ves, Slovakia',
    
    // Europe - Central & Eastern Europe - Slovenia
    'Europe/Ljubljana': 'Ljubljana, Slovenia',
    'Europe/Ljubljana_Maribor': 'Maribor, Slovenia',
    'Europe/Ljubljana_Celje': 'Celje, Slovenia',
    'Europe/Ljubljana_Kranj': 'Kranj, Slovenia',
    'Europe/Ljubljana_Velenje': 'Velenje, Slovenia',
    'Europe/Ljubljana_Koper': 'Koper, Slovenia',
    'Europe/Ljubljana_Novo_Mesto': 'Novo Mesto, Slovenia',
    'Europe/Ljubljana_Ptuj': 'Ptuj, Slovenia',
    'Europe/Ljubljana_Trbovlje': 'Trbovlje, Slovenia',
    'Europe/Ljubljana_Kamnik': 'Kamnik, Slovenia',
    'Europe/Ljubljana_Jesenice': 'Jesenice, Slovenia',
    'Europe/Ljubljana_Nova_Gorica': 'Nova Gorica, Slovenia',
    'Europe/Ljubljana_Domzale': 'Domžale, Slovenia',
    'Europe/Ljubljana_Murska_Sobota': 'Murska Sobota, Slovenia',
    'Europe/Ljubljana_Slovenska_Bistrica': 'Slovenska Bistrica, Slovenia',
    
    // Europe - Central & Eastern Europe - Croatia
    'Europe/Zagreb': 'Zagreb, Croatia',
    'Europe/Zagreb_Split': 'Split, Croatia',
    'Europe/Zagreb_Rijeka': 'Rijeka, Croatia',
    'Europe/Zagreb_Osijek': 'Osijek, Croatia',
    'Europe/Zagreb_Zadar': 'Zadar, Croatia',
    'Europe/Zagreb_Pula': 'Pula, Croatia',
    'Europe/Zagreb_Slavonski_Brod': 'Slavonski Brod, Croatia',
    'Europe/Zagreb_Karlovac': 'Karlovac, Croatia',
    'Europe/Zagreb_Varazdin': 'Varaždin, Croatia',
    'Europe/Zagreb_Sisak': 'Sisak, Croatia',
    'Europe/Zagreb_Velika_Gorica': 'Velika Gorica, Croatia',
    'Europe/Zagreb_Dubrovnik': 'Dubrovnik, Croatia',
    'Europe/Zagreb_Bjelovar': 'Bjelovar, Croatia',
    'Europe/Zagreb_Koprivnica': 'Koprivnica, Croatia',
    'Europe/Zagreb_Sesvete': 'Sesvete, Croatia',
    
    // Europe - Central & Eastern Europe - Serbia
    'Europe/Belgrade': 'Belgrade, Serbia',
    'Europe/Belgrade_Novi_Sad': 'Novi Sad, Serbia',
    'Europe/Belgrade_Nis': 'Niš, Serbia',
    'Europe/Belgrade_Kragujevac': 'Kragujevac, Serbia',
    'Europe/Belgrade_Subotica': 'Subotica, Serbia',
    'Europe/Belgrade_Zrenjanin': 'Zrenjanin, Serbia',
    'Europe/Belgrade_Pancevo': 'Pančevo, Serbia',
    'Europe/Belgrade_Cacak': 'Čačak, Serbia',
    'Europe/Belgrade_Novi_Pazar': 'Novi Pazar, Serbia',
    'Europe/Belgrade_Kraljevo': 'Kraljevo, Serbia',
    'Europe/Belgrade_Smederevo': 'Smederevo, Serbia',
    'Europe/Belgrade_Leskovac': 'Leskovac, Serbia',
    'Europe/Belgrade_Uzice': 'Užice, Serbia',
    'Europe/Belgrade_Vranje': 'Vranje, Serbia',
    'Europe/Belgrade_Sombor': 'Sombor, Serbia',
    
    // Europe - Southeastern Europe - Romania
    'Europe/Bucharest': 'Bucharest, Romania',
    'Europe/Bucharest_Cluj_Napoca': 'Cluj-Napoca, Romania',
    'Europe/Bucharest_Timisoara': 'Timișoara, Romania',
    'Europe/Bucharest_Iasi': 'Iași, Romania',
    'Europe/Bucharest_Constanta': 'Constanța, Romania',
    'Europe/Bucharest_Craiova': 'Craiova, Romania',
    'Europe/Bucharest_Brasov': 'Brașov, Romania',
    'Europe/Bucharest_Galati': 'Galați, Romania',
    'Europe/Bucharest_Ploiesti': 'Ploiești, Romania',
    'Europe/Bucharest_Oradea': 'Oradea, Romania',
    'Europe/Bucharest_Braila': 'Brăila, Romania',
    'Europe/Bucharest_Arad': 'Arad, Romania',
    'Europe/Bucharest_Pitesti': 'Pitești, Romania',
    'Europe/Bucharest_Sibiu': 'Sibiu, Romania',
    'Europe/Bucharest_Bacau': 'Bacău, Romania',
    
    // Europe - Southeastern Europe - Bulgaria
    'Europe/Sofia': 'Sofia, Bulgaria',
    'Europe/Sofia_Plovdiv': 'Plovdiv, Bulgaria',
    'Europe/Sofia_Varna': 'Varna, Bulgaria',
    'Europe/Sofia_Burgas': 'Burgas, Bulgaria',
    'Europe/Sofia_Ruse': 'Ruse, Bulgaria',
    'Europe/Sofia_Stara_Zagora': 'Stara Zagora, Bulgaria',
    'Europe/Sofia_Pleven': 'Pleven, Bulgaria',
    'Europe/Sofia_Sliven': 'Sliven, Bulgaria',
    'Europe/Sofia_Dobrich': 'Dobrich, Bulgaria',
    'Europe/Sofia_Shumen': 'Shumen, Bulgaria',
    'Europe/Sofia_Pernik': 'Pernik, Bulgaria',
    'Europe/Sofia_Haskovo': 'Haskovo, Bulgaria',
    'Europe/Sofia_Yambol': 'Yambol, Bulgaria',
    'Europe/Sofia_Pazardzhik': 'Pazardzhik, Bulgaria',
    'Europe/Sofia_Blagoevgrad': 'Blagoevgrad, Bulgaria',
    
    // Europe - Southeastern Europe - Greece
    'Europe/Athens': '🇬🇷🏛️🏺 Athens, Greece',
    'Europe/Athens_Thessaloniki': '🇬🇷 Thessaloniki, Greece',
    'Europe/Athens_Patras': '🇬🇷 Patras, Greece',
    'Europe/Athens_Piraeus': '🇬🇷 Piraeus, Greece',
    'Europe/Athens_Larissa': '🇬🇷 Larissa, Greece',
    'Europe/Athens_Heraklion': '🇬🇷 Heraklion, Greece',
    'Europe/Athens_Peristeri': '🇬🇷 Peristeri, Greece',
    'Europe/Athens_Kallithea': '🇬🇷 Kallithea, Greece',
    'Europe/Athens_Acharnes': '🇬🇷 Acharnes, Greece',
    'Europe/Athens_Kalamaria': '🇬🇷 Kalamaria, Greece',
    'Europe/Athens_Nikaia': '🇬🇷 Nikaia, Greece',
    'Europe/Athens_Glyfada': '🇬🇷 Glyfada, Greece',
    'Europe/Athens_Volos': '🇬🇷 Volos, Greece',
    'Europe/Athens_Ilio': '🇬🇷 Ilio, Greece',
    'Europe/Athens_Ilioupoli': '🇬🇷 Ilioupoli, Greece',
    
    // Europe - Baltic States - Lithuania
    'Europe/Vilnius': 'Vilnius, Lithuania',
    'Europe/Vilnius_Kaunas': 'Kaunas, Lithuania',
    'Europe/Vilnius_Klaipeda': 'Klaipėda, Lithuania',
    'Europe/Vilnius_Siauliai': 'Šiauliai, Lithuania',
    'Europe/Vilnius_Panevezys': 'Panevėžys, Lithuania',
    'Europe/Vilnius_Alytus': 'Alytus, Lithuania',
    'Europe/Vilnius_Marijampole': 'Marijampolė, Lithuania',
    'Europe/Vilnius_Mazeikiai': 'Mažeikiai, Lithuania',
    'Europe/Vilnius_Jonava': 'Jonava, Lithuania',
    'Europe/Vilnius_Utena': 'Utena, Lithuania',
    'Europe/Vilnius_Kedainiai': 'Kėdainiai, Lithuania',
    'Europe/Vilnius_Telsiai': 'Telšiai, Lithuania',
    'Europe/Vilnius_Visaginas': 'Visaginas, Lithuania',
    'Europe/Vilnius_Taurage': 'Tauragė, Lithuania',
    'Europe/Vilnius_Ukmerge': 'Ukmergė, Lithuania',
    
    // Europe - Baltic States - Latvia
    'Europe/Riga': 'Riga, Latvia',
    'Europe/Riga_Daugavpils': 'Daugavpils, Latvia',
    'Europe/Riga_Liepaja': 'Liepāja, Latvia',
    'Europe/Riga_Jelgava': 'Jelgava, Latvia',
    'Europe/Riga_Jurmala': 'Jūrmala, Latvia',
    'Europe/Riga_Ventspils': 'Ventspils, Latvia',
    'Europe/Riga_Rezekne': 'Rēzekne, Latvia',
    'Europe/Riga_Valmiera': 'Valmiera, Latvia',
    'Europe/Riga_Jekabpils': 'Jēkabpils, Latvia',
    'Europe/Riga_Ogre': 'Ogre, Latvia',
    'Europe/Riga_Tukums': 'Tukums, Latvia',
    'Europe/Riga_Salaspils': 'Salaspils, Latvia',
    'Europe/Riga_Cesis': 'Cēsis, Latvia',
    'Europe/Riga_Kuldiga': 'Kuldīga, Latvia',
    'Europe/Riga_Saldus': 'Saldus, Latvia',
    
    // Europe - Baltic States - Estonia
    'Europe/Tallinn': 'Tallinn, Estonia',
    'Europe/Tallinn_Tartu': 'Tartu, Estonia',
    'Europe/Tallinn_Narva': 'Narva, Estonia',
    'Europe/Tallinn_Parnu': 'Pärnu, Estonia',
    'Europe/Tallinn_Kohtla_Jarve': 'Kohtla-Järve, Estonia',
    'Europe/Tallinn_Viljandi': 'Viljandi, Estonia',
    'Europe/Tallinn_Rakvere': 'Rakvere, Estonia',
    'Europe/Tallinn_Maardu': 'Maardu, Estonia',
    'Europe/Tallinn_Sillamae': 'Sillamäe, Estonia',
    'Europe/Tallinn_Kuressaare': 'Kuressaare, Estonia',
    'Europe/Tallinn_Võru': 'Võru, Estonia',
    'Europe/Tallinn_Valga': 'Valga, Estonia',
    'Europe/Tallinn_Haapsalu': 'Haapsalu, Estonia',
    'Europe/Tallinn_Jõhvi': 'Jõhvi, Estonia',
    'Europe/Tallinn_Paide': 'Paide, Estonia',
    
    // Europe - Eastern Europe - Ukraine
    'Europe/Kiev': 'Kyiv, Ukraine',
    'Europe/Kiev_Kharkiv': 'Kharkiv, Ukraine',
    'Europe/Kiev_Odesa': 'Odesa, Ukraine',
    'Europe/Kiev_Dnipro': 'Dnipro, Ukraine',
    'Europe/Kiev_Donetsk': 'Donetsk, Ukraine',
    'Europe/Kiev_Zaporizhzhia': 'Zaporizhzhia, Ukraine',
    'Europe/Kiev_Lviv': 'Lviv, Ukraine',
    'Europe/Kiev_Kryvyi_Rih': 'Kryvyi Rih, Ukraine',
    'Europe/Kiev_Mykolaiv': 'Mykolaiv, Ukraine',
    'Europe/Kiev_Mariupol': 'Mariupol, Ukraine',
    'Europe/Kiev_Luhansk': 'Luhansk, Ukraine',
    'Europe/Kiev_Vinnytsia': 'Vinnytsia, Ukraine',
    'Europe/Kiev_Makiivka': 'Makiivka, Ukraine',
    'Europe/Kiev_Sevastopol': 'Sevastopol, Ukraine',
    'Europe/Kiev_Simferopol': 'Simferopol, Ukraine',
    
    // Europe - Eastern Europe - Belarus
    'Europe/Minsk': 'Minsk, Belarus',
    'Europe/Minsk_Gomel': 'Gomel, Belarus',
    'Europe/Minsk_Mogilev': 'Mogilev, Belarus',
    'Europe/Minsk_Vitebsk': 'Vitebsk, Belarus',
    'Europe/Minsk_Grodno': 'Grodno, Belarus',
    'Europe/Minsk_Brest': 'Brest, Belarus',
    'Europe/Minsk_Bobruisk': 'Bobruisk, Belarus',
    'Europe/Minsk_Baranovichi': 'Baranovichi, Belarus',
    'Europe/Minsk_Borisov': 'Borisov, Belarus',
    'Europe/Minsk_Pinsk': 'Pinsk, Belarus',
    'Europe/Minsk_Orsha': 'Orsha, Belarus',
    'Europe/Minsk_Mozyr': 'Mozyr, Belarus',
    'Europe/Minsk_Soligorsk': 'Soligorsk, Belarus',
    'Europe/Minsk_Lida': 'Lida, Belarus',
    'Europe/Minsk_Novopolotsk': 'Novopolotsk, Belarus',
    
    // Europe - Russia (European part)
    'Europe/Moscow': '🇷🇺🪆 Moscow, Russia',
    'Europe/Moscow_Saint_Petersburg': '🇷🇺 Saint Petersburg, Russia',
    'Europe/Moscow_Novosibirsk': '🇷🇺 Novosibirsk, Russia',
    'Europe/Moscow_Yekaterinburg': '🇷🇺 Yekaterinburg, Russia',
    'Europe/Moscow_Nizhny_Novgorod': '🇷🇺 Nizhny Novgorod, Russia',
    'Europe/Moscow_Kazan': '🇷🇺 Kazan, Russia',
    'Europe/Moscow_Chelyabinsk': '🇷🇺 Chelyabinsk, Russia',
    'Europe/Moscow_Omsk': '🇷🇺 Omsk, Russia',
    'Europe/Moscow_Rostov_on_Don': '🇷🇺 Rostov-on-Don, Russia',
    'Europe/Moscow_Ufa': '🇷🇺 Ufa, Russia',
    'Europe/Volgograd': '🇷🇺 Volgograd, Russia',
    'Europe/Moscow_Perm': '🇷🇺 Perm, Russia',
    'Europe/Moscow_Krasnoyarsk': '🇷🇺 Krasnoyarsk, Russia',
    'Europe/Moscow_Voronezh': '🇷🇺 Voronezh, Russia',
    'Europe/Moscow_Saratov': '🇷🇺 Saratov, Russia',
    'Europe/Moscow_Krasnodar': '🇷🇺 Krasnodar, Russia',
    'Europe/Moscow_Tolyatti': '🇷🇺 Tolyatti, Russia',
    'Europe/Moscow_Izhevsk': '🇷🇺 Izhevsk, Russia',
    'Europe/Moscow_Barnaul': '🇷🇺 Barnaul, Russia',
    'Europe/Moscow_Ulyanovsk': '🇷🇺 Ulyanovsk, Russia',
    'Europe/Moscow_Irkutsk': '🇷🇺 Irkutsk, Russia',
    'Europe/Moscow_Vladivostok': '🇷🇺 Vladivostok, Russia',
    'Europe/Moscow_Yaroslavl': '🇷🇺 Yaroslavl, Russia',
    'Europe/Moscow_Khabarovsk': '🇷🇺 Khabarovsk, Russia',
    'Europe/Moscow_Makhachkala': '🇷🇺 Makhachkala, Russia',
    'Europe/Moscow_Tomsk': '🇷🇺 Tomsk, Russia',
    'Europe/Moscow_Orenburg': '🇷🇺 Orenburg, Russia',
    'Europe/Moscow_Novokuznetsk': '🇷🇺 Novokuznetsk, Russia',
    'Europe/Moscow_Kemerovo': '🇷🇺 Kemerovo, Russia',
    'Europe/Moscow_Ryazan': '🇷🇺 Ryazan, Russia',
    'Europe/Moscow_Naberezhnye_Chelny': '🇷🇺 Naberezhnye Chelny, Russia',
    'Europe/Moscow_Astrakhan': '🇷🇺 Astrakhan, Russia',
    'Europe/Moscow_Penza': '🇷🇺 Penza, Russia',
    'Europe/Moscow_Lipetsk': '🇷🇺 Lipetsk, Russia',
    'Europe/Moscow_Tula': '🇷🇺 Tula, Russia',
    'Europe/Moscow_Kirov': '🇷🇺 Kirov, Russia',
    'Europe/Moscow_Cheboksary': '🇷🇺 Cheboksary, Russia',
    'Europe/Moscow_Kaliningrad': '🇷🇺 Kaliningrad, Russia',
    'Europe/Moscow_Bryansk': '🇷🇺 Bryansk, Russia',
    'Europe/Moscow_Kursk': '🇷🇺 Kursk, Russia',
    'Europe/Moscow_Ivanovo': '🇷🇺 Ivanovo, Russia',
    'Europe/Moscow_Magnitogorsk': '🇷🇺 Magnitogorsk, Russia',
    'Europe/Moscow_Tver': '🇷🇺 Tver, Russia',
    'Europe/Moscow_Stavropol': '🇷🇺 Stavropol, Russia',
    'Europe/Moscow_Nizhniy_Tagil': '🇷🇺 Nizhniy Tagil, Russia',
    'Europe/Moscow_Belgorod': '🇷🇺 Belgorod, Russia',
    'Europe/Moscow_Arkhangelsk': '🇷🇺 Arkhangelsk, Russia',
    'Europe/Moscow_Vladimir': '🇷🇺 Vladimir, Russia',
    'Europe/Moscow_Sochi': '🇷🇺 Sochi, Russia',
    'Europe/Moscow_Kurgan': '🇷🇺 Kurgan, Russia',
    'Europe/Moscow_Smolensk': '🇷🇺 Smolensk, Russia',
    'Europe/Moscow_Kaluga': '🇷🇺 Kaluga, Russia',
    'Europe/Moscow_Chita': '🇷🇺 Chita, Russia',
    'Europe/Moscow_Oryol': '🇷🇺 Oryol, Russia',
    'Europe/Moscow_Volzhsky': '🇷🇺 Volzhsky, Russia',
    'Europe/Moscow_Cherepovets': '🇷🇺 Cherepovets, Russia',
    'Europe/Moscow_Vladikavkaz': '🇷🇺 Vladikavkaz, Russia',
    'Europe/Moscow_Murmansk': '🇷🇺 Murmansk, Russia',
    'Europe/Moscow_Surgut': '🇷🇺 Surgut, Russia',
    'Europe/Moscow_Vologda': '🇷🇺 Vologda, Russia',
    'Europe/Moscow_Tambov': '🇷🇺 Tambov, Russia',
    'Europe/Moscow_Sterlitamak': '🇷🇺 Sterlitamak, Russia',
    'Europe/Moscow_Grozniy': '🇷🇺 Grozniy, Russia',
    'Europe/Moscow_Yakutsk': '🇷🇺 Yakutsk, Russia',
    'Europe/Moscow_Kostroma': '🇷🇺 Kostroma, Russia',
    'Europe/Moscow_Komsomolsk_on_Amur': '🇷🇺 Komsomolsk-on-Amur, Russia',
    'Europe/Moscow_Petrozavodsk': '🇷🇺 Petrozavodsk, Russia',
    'Europe/Moscow_Taganrog': '🇷🇺 Taganrog, Russia',
    'Europe/Moscow_Nizhnevartovsk': '🇷🇺 Nizhnevartovsk, Russia',
    'Europe/Moscow_Yoshkar_Ola': '🇷🇺 Yoshkar-Ola, Russia',
    'Europe/Moscow_Bratsk': '🇷🇺 Bratsk, Russia',
    'Europe/Moscow_Dzerzhinsk': '🇷🇺 Dzerzhinsk, Russia',
    'Europe/Moscow_Orsk': '🇷🇺 Orsk, Russia',
    'Europe/Moscow_Novorossiysk': '🇷🇺 Novorossiysk, Russia',
    'Europe/Moscow_Nizhnekamsk': '🇷🇺 Nizhnekamsk, Russia',
    'Europe/Moscow_Naltchik': '🇷🇺 Naltchik, Russia',
    'Europe/Moscow_Syktyvkar': '🇷🇺 Syktyvkar, Russia',
    'Europe/Moscow_Angarsk': '🇷🇺 Angarsk, Russia',
    'Europe/Moscow_Balashikha': '🇷🇺 Balashikha, Russia',
    'Europe/Moscow_Novgorod': '🇷🇺 Veliky Novgorod, Russia',
    'Europe/Samara': '🇷🇺 Samara, Russia',
    
    // Asia - East Asia - Japan
    'Asia/Tokyo': '🇯🇵 🌊 Tokyo, Japan',
    'Asia/Tokyo_Yokohama': '🇯🇵 Yokohama, Japan',
    'Asia/Tokyo_Osaka': '🇯🇵 Osaka, Japan',
    'Asia/Tokyo_Nagoya': '🇯🇵 Nagoya, Japan',
    'Asia/Tokyo_Sapporo': '🇯🇵 Sapporo, Japan',
    'Asia/Tokyo_Fukuoka': '🇯🇵 Fukuoka, Japan',
    'Asia/Tokyo_Kobe': '🇯🇵 Kobe, Japan',
    'Asia/Tokyo_Kyoto': '🇯🇵⛩️ Kyoto, Japan',
    'Asia/Tokyo_Kawasaki': '🇯🇵 Kawasaki, Japan',
    'Asia/Tokyo_Saitama': '🇯🇵 Saitama, Japan',
    'Asia/Tokyo_Hiroshima': '🇯🇵 Hiroshima, Japan',
    'Asia/Tokyo_Sendai': '🇯🇵 Sendai, Japan',
    'Asia/Tokyo_Kitakyushu': '🇯🇵 Kitakyushu, Japan',
    'Asia/Tokyo_Chiba': '🇯🇵 Chiba, Japan',
    'Asia/Tokyo_Sakai': '🇯🇵 Sakai, Japan',
    'Asia/Tokyo_Niigata': '🇯🇵 Niigata, Japan',
    'Asia/Tokyo_Hamamatsu': '🇯🇵 Hamamatsu, Japan',
    'Asia/Tokyo_Kumamoto': '🇯🇵 Kumamoto, Japan',
    'Asia/Tokyo_Sagamihara': '🇯🇵 Sagamihara, Japan',
    'Asia/Tokyo_Shizuoka': '🇯🇵 Shizuoka, Japan',
    
    // Asia - East Asia - China
    'Asia/Shanghai': '🇨🇳 Shanghai, China',
    'Asia/Beijing': '🇨🇳 Beijing, China',
    'Asia/Shanghai_Guangzhou': '🇨🇳 Guangzhou, China',
    'Asia/Shanghai_Shenzhen': '🇨🇳 Shenzhen, China',
    'Asia/Shanghai_Tianjin': '🇨🇳 Tianjin, China',
    'Asia/Shanghai_Wuhan': '🇨🇳 Wuhan, China',
    'Asia/Shanghai_Dongguan': '🇨🇳 Dongguan, China',
    'Asia/Shanghai_Chengdu': '🇨🇳 Chengdu, China',
    'Asia/Shanghai_Nanjing': '🇨🇳 Nanjing, China',
    'Asia/Shanghai_Chongqing': '🇨🇳 Chongqing, China',
    'Asia/Shanghai_Xian': '🇨🇳 Xi\'an, China',
    'Asia/Shanghai_Shenyang': '🇨🇳 Shenyang, China',
    'Asia/Shanghai_Hangzhou': '🇨🇳 Hangzhou, China',
    'Asia/Shanghai_Foshan': '🇨🇳 Foshan, China',
    'Asia/Shanghai_Harbin': '🇨🇳 Harbin, China',
    'Asia/Shanghai_Suzhou': '🇨🇳 Suzhou, China',
    'Asia/Shanghai_Qingdao': '🇨🇳 Qingdao, China',
    'Asia/Shanghai_Dalian': '🇨🇳 Dalian, China',
    'Asia/Shanghai_Zhengzhou': '🇨🇳 Zhengzhou, China',
    'Asia/Shanghai_Jinan': '🇨🇳 Jinan, China',
    
    // Asia - East Asia - South Korea
    'Asia/Seoul': '🇰🇷 Seoul, South Korea',
    'Asia/Seoul_Busan': '🇰🇷 Busan, South Korea',
    'Asia/Seoul_Incheon': '🇰🇷 Incheon, South Korea',
    'Asia/Seoul_Daegu': '🇰🇷 Daegu, South Korea',
    'Asia/Seoul_Daejeon': '🇰🇷 Daejeon, South Korea',
    'Asia/Seoul_Gwangju': '🇰🇷 Gwangju, South Korea',
    'Asia/Seoul_Ulsan': '🇰🇷 Ulsan, South Korea',
    'Asia/Seoul_Suwon': '🇰🇷 Suwon, South Korea',
    'Asia/Seoul_Changwon': '🇰🇷 Changwon, South Korea',
    'Asia/Seoul_Goyang': '🇰🇷 Goyang, South Korea',
    
    // Asia - East Asia - Taiwan
    'Asia/Taipei': '🇹🇼 Taipei, Taiwan',
    'Asia/Taipei_Kaohsiung': '🇹🇼 Kaohsiung, Taiwan',
    'Asia/Taipei_Taichung': '🇹🇼 Taichung, Taiwan',
    'Asia/Taipei_Tainan': '🇹🇼 Tainan, Taiwan',
    'Asia/Taipei_Taoyuan': '🇹🇼 Taoyuan, Taiwan',
    'Asia/Taipei_Hsinchu': '🇹🇼 Hsinchu, Taiwan',
    
    // Asia - East Asia - Hong Kong & Macau
    'Asia/Hong_Kong': '🇭🇰 Hong Kong',
    'Asia/Macau': '🇲🇴 Macau',
    
    // Asia - Southeast Asia - Thailand
    'Asia/Bangkok': '🇹🇭🛕 Bangkok, Thailand',
    'Asia/Bangkok_Chiang_Mai': '🇹🇭🐘 Chiang Mai, Thailand',
    'Asia/Bangkok_Phuket': '🇹🇭🧉 Phuket, Thailand',
    'Asia/Bangkok_Pattaya': '🇹🇭 Pattaya, Thailand',
    'Asia/Bangkok_Hat_Yai': '🇹🇭 Hat Yai, Thailand',
    'Asia/Bangkok_Nakhon_Ratchasima': '🇹🇭 Nakhon Ratchasima, Thailand',
    'Asia/Bangkok_Chiang_Rai': '🇹🇭 Chiang Rai, Thailand',
    'Asia/Bangkok_Udon_Thani': '🇹🇭 Udon Thani, Thailand',
    'Asia/Bangkok_Surat_Thani': '🇹🇭 Surat Thani, Thailand',
    'Asia/Bangkok_Khon_Kaen': '🇹🇭 Khon Kaen, Thailand',
    
    // Asia - Southeast Asia - Malaysia
    'Asia/Kuala_Lumpur': '🇲🇾 Kuala Lumpur, Malaysia',
    'Asia/Kuala_Lumpur_George_Town': '🇲🇾 George Town, Malaysia',
    'Asia/Kuala_Lumpur_Ipoh': '🇲🇾 Ipoh, Malaysia',
    'Asia/Kuala_Lumpur_Shah_Alam': '🇲🇾 Shah Alam, Malaysia',
    'Asia/Kuala_Lumpur_Petaling_Jaya': '🇲🇾 Petaling Jaya, Malaysia',
    'Asia/Kuala_Lumpur_Klang': '🇲🇾 Klang, Malaysia',
    'Asia/Kuala_Lumpur_Johor_Bahru': '🇲🇾 Johor Bahru, Malaysia',
    'Asia/Kuala_Lumpur_Subang_Jaya': '🇲🇾 Subang Jaya, Malaysia',
    'Asia/Kuala_Lumpur_Kota_Kinabalu': '🇲🇾 Kota Kinabalu, Malaysia',
    'Asia/Kuala_Lumpur_Kuching': '🇲🇾 Kuching, Malaysia',
    'Asia/Kuala_Lumpur_Ampang_Jaya': '🇲🇾 Ampang Jaya, Malaysia',
    'Asia/Kuala_Lumpur_Malacca': '🇲🇾 Malacca, Malaysia',
    'Asia/Kuala_Lumpur_Alor_Setar': '🇲🇾 Alor Setar, Malaysia',
    'Asia/Kuala_Lumpur_Miri': '🇲🇾 Miri, Malaysia',
    'Asia/Kuala_Lumpur_Tawau': '🇲🇾 Tawau, Malaysia',
    
    // Asia - Southeast Asia - Indonesia
    'Asia/Jakarta': '🇮🇩 Jakarta, Indonesia',
    'Asia/Jakarta_Surabaya': '🇮🇩 Surabaya, Indonesia',
    'Asia/Jakarta_Bandung': '🇮🇩 Bandung, Indonesia',
    'Asia/Jakarta_Medan': '🇮🇩 Medan, Indonesia',
    'Asia/Jakarta_Semarang': '🇮🇩 Semarang, Indonesia',
    'Asia/Jakarta_Makassar': '🇮🇩 Makassar, Indonesia',
    'Asia/Jakarta_Palembang': '🇮🇩 Palembang, Indonesia',
    'Asia/Jakarta_Tangerang': '🇮🇩 Tangerang, Indonesia',
    'Asia/Jakarta_Depok': '🇮🇩 Depok, Indonesia',
    'Asia/Jakarta_Bekasi': '🇮🇩 Bekasi, Indonesia',
    'Asia/Jakarta_Padang': '🇮🇩 Padang, Indonesia',
    'Asia/Jakarta_Denpasar': '🇮🇩 Denpasar, Bali',
    'Asia/Jakarta_Ubud': '🐒 Ubud, Bali',
    'Asia/Jakarta_Canggu': '🏄 Canggu, Bali',
    'Asia/Jakarta_Kuta': '🇮🇩 Kuta, Bali',
    'Asia/Jakarta_Seminyak': '🇮🇩 Seminyak, Bali',
    'Asia/Jakarta_Sanur': '🇮🇩 Sanur, Bali',
    'Asia/Jakarta_Nusa_Dua': '🇮🇩 Nusa Dua, Bali',
    'Asia/Jakarta_Jimbaran': '🇮🇩 Jimbaran, Bali',
    'Asia/Jakarta_Uluwatu': '🇮🇩 Uluwatu, Bali',
    'Asia/Jakarta_Tabanan': '🇮🇩 Tabanan, Bali',
    'Asia/Jakarta_Gianyar': '🇮🇩 Gianyar, Bali',
    'Asia/Jakarta_Klungkung': '🇮🇩 Klungkung, Bali',
    'Asia/Jakarta_Bangli': '🇮🇩 Bangli, Bali',
    'Asia/Jakarta_Karangasem': '🇮🇩 Karangasem, Bali',
    'Asia/Jakarta_Buleleng': '🇮🇩 Buleleng, Bali',
    'Asia/Jakarta_Candidasa': '🇮🇩 Candidasa, Bali',
    'Asia/Jakarta_Lovina': '🇮🇩 Lovina, Bali',
    'Asia/Jakarta_Amed': '🇮🇩 Amed, Bali',
    'Asia/Jakarta_Munduk': '🇮🇩 Munduk, Bali',
    'Asia/Jakarta_Sidemen': '🇮🇩 Sidemen, Bali',
    'Asia/Jakarta_Samarinda': '🇮🇩 Samarinda, Indonesia',
    'Asia/Jakarta_Bandar_Lampung': '🇮🇩 Bandar Lampung, Indonesia',
    'Asia/Jakarta_Pekanbaru': '🇮🇩 Pekanbaru, Indonesia',
    'Asia/Jakarta_Yogyakarta': '🇮🇩 Yogyakarta, Indonesia',
    'Asia/Jakarta_Bogor': '🇮🇩 Bogor, Indonesia',
    'Asia/Jakarta_Malang': '🇮🇩 Malang, Indonesia',
    'Asia/Jakarta_Balikpapan': '🇮🇩 Balikpapan, Indonesia',
    'Asia/Jakarta_Pontianak': '🇮🇩 Pontianak, Indonesia',
    
    // Asia - Southeast Asia - Philippines
    'Asia/Manila': '🇵🇭 Manila, Philippines',
    'Asia/Manila_Quezon_City': '🇵🇭 Quezon City, Philippines',
    'Asia/Manila_Davao': '🇵🇭 Davao City, Philippines',
    'Asia/Manila_Caloocan': '🇵🇭 Caloocan, Philippines',
    'Asia/Manila_Cebu_City': '🇵🇭 Cebu City, Philippines',
    'Asia/Manila_Zamboanga': '🇵🇭 Zamboanga City, Philippines',
    'Asia/Manila_Antipolo': '🇵🇭 Antipolo, Philippines',
    'Asia/Manila_Taguig': '🇵🇭 Taguig, Philippines',
    'Asia/Manila_Cagayan_de_Oro': '🇵🇭 Cagayan de Oro, Philippines',
    'Asia/Manila_Paranaque': '🇵🇭 Parañaque, Philippines',
    'Asia/Manila_Makati': '🇵🇭 Makati, Philippines',
    'Asia/Manila_Iloilo_City': '🇵🇭 Iloilo City, Philippines',
    'Asia/Manila_Marikina': '🇵🇭 Marikina, Philippines',
    'Asia/Manila_Muntinlupa': '🇵🇭 Muntinlupa, Philippines',
    'Asia/Manila_Las_Pinas': '🇵🇭 Las Piñas, Philippines',
    
    // Asia - Southeast Asia - Vietnam
    'Asia/Ho_Chi_Minh': '🇻🇳 Ho Chi Minh City, Vietnam',
    'Asia/Ho_Chi_Minh_Hanoi': '🇻🇳 Hanoi, Vietnam',
    'Asia/Ho_Chi_Minh_Haiphong': '🇻🇳 Haiphong, Vietnam',
    'Asia/Ho_Chi_Minh_Can_Tho': '🇻🇳 Can Tho, Vietnam',
    'Asia/Ho_Chi_Minh_Da_Nang': '🇻🇳 Da Nang, Vietnam',
    'Asia/Ho_Chi_Minh_Bien_Hoa': '🇻🇳 Bien Hoa, Vietnam',
    'Asia/Ho_Chi_Minh_Hue': '🇻🇳 Hue, Vietnam',
    'Asia/Ho_Chi_Minh_Nha_Trang': '🇻🇳 Nha Trang, Vietnam',
    'Asia/Ho_Chi_Minh_Buon_Ma_Thuot': '🇻🇳 Buon Ma Thuot, Vietnam',
    'Asia/Ho_Chi_Minh_Vung_Tau': '🇻🇳 Vung Tau, Vietnam',
    
    // Asia - Southeast Asia - Singapore
    'Asia/Singapore': '🇸🇬 Singapore',
    
    // Asia - Southeast Asia - Myanmar
    'Asia/Yangon': '🇲🇲 Yangon, Myanmar',
    'Asia/Yangon_Mandalay': '🇲🇲 Mandalay, Myanmar',
    'Asia/Yangon_Naypyidaw': '🇲🇲 Naypyidaw, Myanmar',
    'Asia/Yangon_Mawlamyine': '🇲🇲 Mawlamyine, Myanmar',
    'Asia/Yangon_Bago': '🇲🇲 Bago, Myanmar',
    'Asia/Yangon_Pathein': '🇲🇲 Pathein, Myanmar',
    'Asia/Yangon_Monywa': '🇲🇲 Monywa, Myanmar',
    'Asia/Yangon_Meiktila': '🇲🇲 Meiktila, Myanmar',
    
    // Asia - Southeast Asia - Cambodia
    'Asia/Phnom_Penh': '🇰🇭 Phnom Penh, Cambodia',
    'Asia/Phnom_Penh_Siem_Reap': '🇰🇭 Siem Reap, Cambodia',
    'Asia/Phnom_Penh_Battambang': '🇰🇭 Battambang, Cambodia',
    'Asia/Phnom_Penh_Sihanoukville': '🇰🇭 Sihanoukville, Cambodia',
    
    // Asia - Southeast Asia - Laos
    'Asia/Vientiane': '🇱🇦 Vientiane, Laos',
    'Asia/Vientiane_Luang_Prabang': '🇱🇦 Luang Prabang, Laos',
    'Asia/Vientiane_Pakse': '🇱🇦 Pakse, Laos',
    'Asia/Vientiane_Savannakhet': '🇱🇦 Savannakhet, Laos',
    
    // Asia - Southeast Asia - Brunei
    'Asia/Brunei': '🇧🇳 Bandar Seri Begawan, Brunei',
    
    // Asia - Southeast Asia - Timor-Leste
    'Asia/Dili': '🇹🇱 Dili, Timor-Leste',
    
    // Asia - South Asia - India
    'Asia/Kolkata': '🇮🇳 Kolkata (Calcutta), India',
    'Asia/Kolkata_Mumbai': '🇮🇳 Mumbai (Bombay), India',
    'Asia/Kolkata_Delhi': '🇮🇳 New Delhi, India',
    'Asia/Kolkata_Bangalore': '🇮🇳 Bangalore, India',
    'Asia/Kolkata_Hyderabad': '🇮🇳 Hyderabad, India',
    'Asia/Kolkata_Ahmedabad': '🇮🇳 Ahmedabad, India',
    'Asia/Kolkata_Chennai': '🇮🇳 Chennai (Madras), India',
    'Asia/Kolkata_Pune': '🇮🇳 Pune, India',
    'Asia/Kolkata_Surat': '🇮🇳 Surat, India',
    'Asia/Kolkata_Jaipur': '🇮🇳 Jaipur, India',
    'Asia/Kolkata_Lucknow': '🇮🇳 Lucknow, India',
    'Asia/Kolkata_Kanpur': '🇮🇳 Kanpur, India',
    'Asia/Kolkata_Nagpur': '🇮🇳 Nagpur, India',
    'Asia/Kolkata_Indore': '🇮🇳 Indore, India',
    'Asia/Kolkata_Thane': '🇮🇳 Thane, India',
    'Asia/Kolkata_Bhopal': '🇮🇳 Bhopal, India',
    'Asia/Kolkata_Visakhapatnam': '🇮🇳 Visakhapatnam, India',
    'Asia/Kolkata_Pimpri': '🇮🇳 Pimpri-Chinchwad, India',
    'Asia/Kolkata_Patna': '🇮🇳 Patna, India',
    'Asia/Kolkata_Vadodara': '🇮🇳 Vadodara, India',
    'Asia/Kolkata_Ghaziabad': '🇮🇳 Ghaziabad, India',
    'Asia/Kolkata_Ludhiana': '🇮🇳 Ludhiana, India',
    'Asia/Kolkata_Agra': '🕌 Agra, India',
    'Asia/Kolkata_Nashik': '🇮🇳 Nashik, India',
    'Asia/Kolkata_Faridabad': '🇮🇳 Faridabad, India',
    'Asia/Kolkata_Meerut': '🇮🇳 Meerut, India',
    'Asia/Kolkata_Rajkot': '🇮🇳 Rajkot, India',
    'Asia/Kolkata_Kalyan': '🇮🇳 Kalyan-Dombivali, India',
    'Asia/Kolkata_Vasai': '🇮🇳 Vasai-Virar, India',
    'Asia/Kolkata_Varanasi': '🇮🇳 Varanasi, India',
    'Asia/Kolkata_Srinagar': '🇮🇳 Srinagar, India',
    'Asia/Kolkata_Aurangabad': '🇮🇳 Aurangabad, India',
    'Asia/Kolkata_Dhanbad': '🇮🇳 Dhanbad, India',
    'Asia/Kolkata_Amritsar': '🇮🇳 Amritsar, India',
    'Asia/Kolkata_Navi_Mumbai': '🇮🇳 Navi Mumbai, India',
    'Asia/Kolkata_Allahabad': '🇮🇳 Allahabad, India',
    'Asia/Kolkata_Ranchi': '🇮🇳 Ranchi, India',
    'Asia/Kolkata_Howrah': '🇮🇳 Howrah, India',
    'Asia/Kolkata_Coimbatore': '🇮🇳 Coimbatore, India',
    'Asia/Kolkata_Jabalpur': '🇮🇳 Jabalpur, India',
    'Asia/Kolkata_Gwalior': '🇮🇳 Gwalior, India',
    'Asia/Kolkata_Vijayawada': '🇮🇳 Vijayawada, India',
    'Asia/Kolkata_Jodhpur': '🇮🇳 Jodhpur, India',
    'Asia/Kolkata_Madurai': '🇮🇳 Madurai, India',
    'Asia/Kolkata_Raipur': '🇮🇳 Raipur, India',
    'Asia/Kolkata_Kota': '🇮🇳 Kota, India',
    'Asia/Kolkata_Guwahati': '🇮🇳 Guwahati, India',
    'Asia/Kolkata_Chandigarh': '🇮🇳 Chandigarh, India',
    'Asia/Kolkata_Thiruvananthapuram': '🇮🇳 Thiruvananthapuram, India',
    'Asia/Kolkata_Solapur': '🇮🇳 Solapur, India',
    'Asia/Kolkata_Hubballi': '🇮🇳 Hubballi-Dharwad, India',
    'Asia/Kolkata_Tiruchirappalli': '🇮🇳 Tiruchirappalli, India',
    'Asia/Kolkata_Bareilly': '🇮🇳 Bareilly, India',
    'Asia/Kolkata_Mysore': '🇮🇳 Mysore, India',
    'Asia/Kolkata_Salem': '🇮🇳 Salem, India',
    'Asia/Kolkata_Mira': '🇮🇳 Mira-Bhayandar, India',
    
    // Asia - South Asia - Pakistan
    'Asia/Karachi': '🇵🇰 Karachi, Pakistan',
    'Asia/Karachi_Lahore': '🇵🇰 Lahore, Pakistan',
    'Asia/Karachi_Faisalabad': '🇵🇰 Faisalabad, Pakistan',
    'Asia/Karachi_Rawalpindi': '🇵🇰 Rawalpindi, Pakistan',
    'Asia/Karachi_Gujranwala': '🇵🇰 Gujranwala, Pakistan',
    'Asia/Karachi_Peshawar': '🇵🇰 Peshawar, Pakistan',
    'Asia/Karachi_Multan': '🇵🇰 Multan, Pakistan',
    'Asia/Karachi_Hyderabad': '🇵🇰 Hyderabad, Pakistan',
    'Asia/Karachi_Islamabad': '🇵🇰 Islamabad, Pakistan',
    'Asia/Karachi_Quetta': '🇵🇰 Quetta, Pakistan',
    'Asia/Karachi_Bahawalpur': 'Bahawalpur, Pakistan',
    'Asia/Karachi_Sargodha': 'Sargodha, Pakistan',
    'Asia/Karachi_Sialkot': 'Sialkot, Pakistan',
    'Asia/Karachi_Sukkur': 'Sukkur, Pakistan',
    'Asia/Karachi_Larkana': 'Larkana, Pakistan',
    'Asia/Karachi_Sheikhupura': 'Sheikhupura, Pakistan',
    'Asia/Karachi_Jhang': 'Jhang, Pakistan',
    'Asia/Karachi_Rahim_Yar_Khan': 'Rahim Yar Khan, Pakistan',
    'Asia/Karachi_Gujrat': 'Gujrat, Pakistan',
    'Asia/Karachi_Kasur': 'Kasur, Pakistan',
    'Asia/Karachi_Mardan': 'Mardan, Pakistan',
    'Asia/Karachi_Mingora': 'Mingora, Pakistan',
    'Asia/Karachi_Dera_Ghazi_Khan': 'Dera Ghazi Khan, Pakistan',
    'Asia/Karachi_Sahiwal': 'Sahiwal, Pakistan',
    'Asia/Karachi_Nawabshah': 'Nawabshah, Pakistan',
    'Asia/Karachi_Okara': 'Okara, Pakistan',
    
    // Asia - South Asia - Bangladesh
    'Asia/Dhaka': '🇧🇩 Dhaka, Bangladesh',
    'Asia/Dhaka_Chittagong': 'Chittagong, Bangladesh',
    'Asia/Dhaka_Khulna': 'Khulna, Bangladesh',
    'Asia/Dhaka_Rajshahi': 'Rajshahi, Bangladesh',
    'Asia/Dhaka_Sylhet': 'Sylhet, Bangladesh',
    'Asia/Dhaka_Barisal': 'Barisal, Bangladesh',
    'Asia/Dhaka_Rangpur': 'Rangpur, Bangladesh',
    'Asia/Dhaka_Comilla': 'Comilla, Bangladesh',
    'Asia/Dhaka_Mymensingh': 'Mymensingh, Bangladesh',
    'Asia/Dhaka_Cox_Bazar': 'Cox\'s Bazar, Bangladesh',
    
    // Asia - South Asia - Sri Lanka
    'Asia/Colombo': '🇱🇰 Colombo, Sri Lanka',
    'Asia/Colombo_Dehiwala': 'Dehiwala-Mount Lavinia, Sri Lanka',
    'Asia/Colombo_Moratuwa': 'Moratuwa, Sri Lanka',
    'Asia/Colombo_Negombo': 'Negombo, Sri Lanka',
    'Asia/Colombo_Kandy': 'Kandy, Sri Lanka',
    'Asia/Colombo_Kalmunai': 'Kalmunai, Sri Lanka',
    'Asia/Colombo_Galle': 'Galle, Sri Lanka',
    'Asia/Colombo_Trincomalee': 'Trincomalee, Sri Lanka',
    'Asia/Colombo_Batticaloa': 'Batticaloa, Sri Lanka',
    'Asia/Colombo_Jaffna': 'Jaffna, Sri Lanka',
    
    // Asia - South Asia - Nepal
    'Asia/Kathmandu': '🇳🇵 Kathmandu, Nepal',
    'Asia/Kathmandu_Pokhara': 'Pokhara, Nepal',
    'Asia/Kathmandu_Lalitpur': 'Lalitpur, Nepal',
    'Asia/Kathmandu_Bharatpur': 'Bharatpur, Nepal',
    'Asia/Kathmandu_Biratnagar': 'Biratnagar, Nepal',
    'Asia/Kathmandu_Birgunj': 'Birgunj, Nepal',
    'Asia/Kathmandu_Dharan': 'Dharan, Nepal',
    'Asia/Kathmandu_Butwal': 'Butwal, Nepal',
    
    // Asia - South Asia - Bhutan
    'Asia/Thimphu': '🇧🇹 Thimphu, Bhutan',
    'Asia/Thimphu_Phuntsholing': 'Phuntsholing, Bhutan',
    'Asia/Thimphu_Punakha': 'Punakha, Bhutan',
    'Asia/Thimphu_Wangdue': 'Wangdue Phodrang, Bhutan',
    
    // Asia - South Asia - Maldives
    'Indian/Maldives': 'Malé, Maldives',
    
    // Asia - Central Asia - Kazakhstan
    'Asia/Almaty': '🇰🇿 Almaty, Kazakhstan',
    'Asia/Qyzylorda': '🇰🇿 Qyzylorda, Kazakhstan',
    'Asia/Qostanay': '🇰🇿 Qostanay, Kazakhstan',
    'Asia/Aqtobe': '🇰🇿 Aqtobe, Kazakhstan',
    'Asia/Aqtau': '🇰🇿 Aqtau, Kazakhstan',
    'Asia/Atyrau': '🇰🇿 Atyrau, Kazakhstan',
    'Asia/Oral': '🇰🇿 Oral, Kazakhstan',
    'Asia/Almaty_Shymkent': '🇰🇿 Shymkent, Kazakhstan',
    'Asia/Almaty_Taraz': '🇰🇿 Taraz, Kazakhstan',
    'Asia/Almaty_Astana': '🇰🇿 Nur-Sultan (Astana), Kazakhstan',
    'Asia/Almaty_Karaganda': '🇰🇿 Karaganda, Kazakhstan',
    'Asia/Almaty_Pavlodar': '🇰🇿 Pavlodar, Kazakhstan',
    
    // Asia - Central Asia - Uzbekistan
    'Asia/Tashkent': '🇺🇿 Tashkent, Uzbekistan',
    'Asia/Samarkand': '🇺🇿 Samarkand, Uzbekistan',
    'Asia/Tashkent_Namangan': '🇺🇿 Namangan, Uzbekistan',
    'Asia/Tashkent_Andijan': '🇺🇿 Andijan, Uzbekistan',
    'Asia/Tashkent_Bukhara': '🇺🇿 Bukhara, Uzbekistan',
    'Asia/Tashkent_Khiva': '🇺🇿 Khiva, Uzbekistan',
    'Asia/Tashkent_Nukus': '🇺🇿 Nukus, Uzbekistan',
    'Asia/Tashkent_Urgench': '🇺🇿 Urgench, Uzbekistan',
    'Asia/Tashkent_Qarshi': '🇺🇿 Qarshi, Uzbekistan',
    'Asia/Tashkent_Termez': '🇺🇿 Termez, Uzbekistan',
    
    // Asia - Central Asia - Kyrgyzstan
    'Asia/Bishkek': '🇰🇬 Bishkek, Kyrgyzstan',
    'Asia/Bishkek_Osh': '🇰🇬 Osh, Kyrgyzstan',
    'Asia/Bishkek_Jalal_Abad': '🇰🇬 Jalal-Abad, Kyrgyzstan',
    'Asia/Bishkek_Karakol': '🇰🇬 Karakol, Kyrgyzstan',
    'Asia/Bishkek_Tokmok': '🇰🇬 Tokmok, Kyrgyzstan',
    'Asia/Bishkek_Naryn': '🇰🇬 Naryn, Kyrgyzstan',
    'Asia/Bishkek_Batken': '🇰🇬 Batken, Kyrgyzstan',
    
    // Asia - Central Asia - Tajikistan
    'Asia/Dushanbe': '🇹🇯 Dushanbe, Tajikistan',
    'Asia/Dushanbe_Khujand': '🇹🇯 Khujand, Tajikistan',
    'Asia/Dushanbe_Kulob': '🇹🇯 Kulob, Tajikistan',
    'Asia/Dushanbe_Qurghonteppa': '🇹🇯 Qurghonteppa, Tajikistan',
    'Asia/Dushanbe_Istaravshan': '🇹🇯 Istaravshan, Tajikistan',
    'Asia/Dushanbe_Khorog': '🇹🇯 Khorog, Tajikistan',
    
    // Asia - Central Asia - Turkmenistan
    'Asia/Ashgabat': '🇹🇲 Ashgabat, Turkmenistan',
    'Asia/Ashgabat_Turkmenbashi': '🇹🇲 Turkmenbashi, Turkmenistan',
    'Asia/Ashgabat_Dashoguz': '🇹🇲 Dashoguz, Turkmenistan',
    'Asia/Ashgabat_Mary': '🇹🇲 Mary, Turkmenistan',
    'Asia/Ashgabat_Turkmenabat': '🇹🇲 Turkmenabat, Turkmenistan',
    'Asia/Ashgabat_Balkanabat': '🇹🇲 Balkanabat, Turkmenistan',
    
    // Asia - Central Asia - Afghanistan
    'Asia/Kabul': '🇦🇫 Kabul, Afghanistan',
    'Asia/Kabul_Kandahar': '🇦🇫 Kandahar, Afghanistan',
    'Asia/Kabul_Herat': '🇦🇫 Herat, Afghanistan',
    'Asia/Kabul_Mazar': '🇦🇫 Mazar-i-Sharif, Afghanistan',
    'Asia/Kabul_Kunduz': '🇦🇫 Kunduz, Afghanistan',
    'Asia/Kabul_Jalalabad': '🇦🇫 Jalalabad, Afghanistan',
    'Asia/Kabul_Ghazni': '🇦🇫 Ghazni, Afghanistan',
    'Asia/Kabul_Bamyan': '🇦🇫 Bamyan, Afghanistan',
    
    // Asia - Western Asia / Middle East - UAE
    'Asia/Dubai': '🇦🇪🐪 🕌 Dubai, UAE',
    'Asia/Dubai_Abu_Dhabi': '🇦🇪🐪 🕌 Abu Dhabi, UAE',
    'Asia/Dubai_Sharjah': '🇦🇪🐪 🕌 Sharjah, UAE',
    'Asia/Dubai_Al_Ain': '🇦🇪🐪 🕌 Al Ain, UAE',
    'Asia/Dubai_Ajman': '🇦🇪🐪 🕌 Ajman, UAE',
    'Asia/Dubai_Ras_Al_Khaimah': '🇦🇪🐪 🕌 Ras Al Khaimah, UAE',
    'Asia/Dubai_Fujairah': '🇦🇪🐪 🕌 Fujairah, UAE',
    
    // Asia - Western Asia / Middle East - Saudi Arabia
    'Asia/Riyadh': '🇸🇦 Riyadh, Saudi Arabia',
    'Asia/Riyadh_Jeddah': '🇸🇦 Jeddah, Saudi Arabia',
    'Asia/Riyadh_Mecca': '🇸🇦☪️🧎‍♂️🕋 Mecca, Saudi Arabia',
    'Asia/Riyadh_Medina': '🇸🇦☪️🧎‍♂️ Medina, Saudi Arabia',
    'Asia/Riyadh_Dammam': '🇸🇦 Dammam, Saudi Arabia',
    'Asia/Riyadh_Khobar': '🇸🇦 Khobar, Saudi Arabia',
    'Asia/Riyadh_Taif': '🇸🇦 Taif, Saudi Arabia',
    'Asia/Riyadh_Tabuk': '🇸🇦 Tabuk, Saudi Arabia',
    'Asia/Riyadh_Buraidah': '🇸🇦 Buraidah, Saudi Arabia',
    'Asia/Riyadh_Abha': '🇸🇦 Abha, Saudi Arabia',
    
    // Asia - Western Asia / Middle East - Other Gulf States
    'Asia/Kuwait': '🇰🇼 Kuwait City, Kuwait',
    'Asia/Doha': '🇶🇦 Doha, Qatar',
    'Asia/Bahrain': '🇧🇭 Manama, Bahrain',🇷🇺
    'Asia/Baghdad': '🇮🇶 Baghdad, Iraq',
    'Asia/Tehran': '🇮🇷 Tehran, Iran',
    'Asia/Jerusalem': '🇮🇱🕎 Jerusalem, Israel',
    'Asia/Damascus': '🇸🇾 Damascus, Syria',
    'Asia/Beirut': '🇱🇧 Beirut, Lebanon',
    'Asia/Amman': '🇯🇴 Amman, Jordan',
    'Europe/Istanbul': '🇹🇷🧿☪︎🕌𓂃 ོ𓂃 Istanbul, Turkey',
    'Asia/Yerevan': '🇦🇲 Yerevan, Armenia',
    'Asia/Baku': '🇦🇿 Baku, Azerbaijan',
    'Asia/Tbilisi': '🇬🇪 Tbilisi, Georgia',
    
    // Asia - Russia (Asian part)
    'Asia/Yekaterinburg': '🇷🇺 Yekaterinburg, Russia',
    'Asia/Omsk': '🇷🇺 Omsk, Russia',
    'Asia/Krasnoyarsk': '🇷🇺 Krasnoyarsk, Russia',
    'Asia/Irkutsk': '🇷🇺 Irkutsk, Russia',
    'Asia/Yakutsk': '🇷🇺 Yakutsk, Russia',
    'Asia/Vladivostok': '🇷🇺 Vladivostok, Russia',
    'Asia/Magadan': '🇷🇺 Magadan, Russia',
    'Asia/Kamchatka': '🇷🇺 Petropavlovsk-Kamchatsky, Russia',
    
    // Africa - North Africa - Egypt
    'Africa/Cairo': '🔺 Cairo, Egypt',
    'Africa/Cairo_Alexandria': '🇪🇬 Alexandria, Egypt',
    'Africa/Cairo_Giza': '🇪🇬 Giza, Egypt',
    'Africa/Cairo_Shubra_El_Kheima': '🇪🇬 Shubra El-Kheima, Egypt',
    'Africa/Cairo_Port_Said': '🇪🇬 Port Said, Egypt',
    'Africa/Cairo_Suez': '🇪🇬 Suez, Egypt',
    'Africa/Cairo_Luxor': '🇪🇬 Luxor, Egypt',
    'Africa/Cairo_Aswan': '🇪🇬 Aswan, Egypt',
    'Africa/Cairo_Asyut': '🇪🇬 Asyut, Egypt',
    'Africa/Cairo_Ismailia': '🇪🇬 Ismailia, Egypt',
    'Africa/Cairo_Fayyum': '🇪🇬 Fayyum, Egypt',
    'Africa/Cairo_Zagazig': '🇪🇬 Zagazig, Egypt',
    'Africa/Cairo_Damietta': '🇪🇬 Damietta, Egypt',
    'Africa/Cairo_Assiut': '🇪🇬 Assiut, Egypt',
    'Africa/Cairo_Minya': '🇪🇬 Minya, Egypt',
    'Africa/Cairo_Damanhur': '🇪🇬 Damanhur, Egypt',
    'Africa/Cairo_Beni_Suef': '🇪🇬 Beni Suef, Egypt',
    'Africa/Cairo_Hurghada': '🇪🇬 Hurghada, Egypt',
    'Africa/Cairo_Qena': '🇪🇬 Qena, Egypt',
    'Africa/Cairo_Sohag': '🇪🇬 Sohag, Egypt',
    'Africa/Cairo_Shibin_El_Kom': '🇪🇬 Shibin El Kom, Egypt',
    'Africa/Cairo_Banha': '🇪🇬 Banha, Egypt',
    'Africa/Cairo_Kafr_el_Sheikh': '🇪🇬 Kafr el-Sheikh, Egypt',
    'Africa/Cairo_Arish': '🇪🇬 Arish, Egypt',
    'Africa/Cairo_Mallawi': '🇪🇬 Mallawi, Egypt',
    
    // Africa - North Africa - Morocco
    'Africa/Casablanca': '🇲🇦 Casablanca, Morocco',
    'Africa/Casablanca_Rabat': '🇲🇦 Rabat, Morocco',
    'Africa/Casablanca_Fes': '🇲🇦 Fes, Morocco',
    'Africa/Casablanca_Marrakech': '🇲🇦 Marrakech, Morocco',
    'Africa/Casablanca_Agadir': '🇲🇦 Agadir, Morocco',
    'Africa/Casablanca_Tangier': '🇲🇦 Tangier, Morocco',
    'Africa/Casablanca_Meknes': '🇲🇦 Meknes, Morocco',
    'Africa/Casablanca_Oujda': '🇲🇦 Oujda, Morocco',
    'Africa/Casablanca_Kenitra': '🇲🇦 Kenitra, Morocco',
    'Africa/Casablanca_Tetouan': '🇲🇦 Tetouan, Morocco',
    'Africa/Casablanca_Safi': '🇲🇦 Safi, Morocco',
    'Africa/Casablanca_Mohammedia': '🇲🇦 Mohammedia, Morocco',
    'Africa/Casablanca_Khouribga': '🇲🇦 Khouribga, Morocco',
    'Africa/Casablanca_El_Jadida': '🇲🇦 El Jadida, Morocco',
    'Africa/Casablanca_Beni_Mellal': '🇲🇦 Beni Mellal, Morocco',
    'Africa/Casablanca_Nador': '🇲🇦 Nador, Morocco',
    'Africa/Casablanca_Taza': '🇲🇦 Taza, Morocco',
    'Africa/Casablanca_Settat': '🇲🇦 Settat, Morocco',
    'Africa/Casablanca_Larache': '🇲🇦 Larache, Morocco',
    'Africa/Casablanca_Ksar_el_Kebir': '🇲🇦 Ksar el-Kebir, Morocco',
    'Africa/Casablanca_Khemisset': '🇲🇦 Khemisset, Morocco',
    'Africa/Casablanca_Guelmim': '🇲🇦 Guelmim, Morocco',
    'Africa/Casablanca_Berrechid': '🇲🇦 Berrechid, Morocco',
    'Africa/Casablanca_Wazzan': '🇲🇦 Wazzan, Morocco',
    
    // Africa - North Africa - Tunisia
    'Africa/Tunis': '🇹🇳 Tunis, Tunisia',
    'Africa/Tunis_Sfax': '🇹🇳 Sfax, Tunisia',
    'Africa/Tunis_Sousse': '🇹🇳 Sousse, Tunisia',
    'Africa/Tunis_Ettadhamen': '🇹🇳 Ettadhamen, Tunisia',
    'Africa/Tunis_Kairouan': '🇹🇳 Kairouan, Tunisia',
    'Africa/Tunis_Bizerte': '🇹🇳 Bizerte, Tunisia',
    'Africa/Tunis_Gabes': '🇹🇳 Gabès, Tunisia',
    'Africa/Tunis_Ariana': '🇹🇳 Ariana, Tunisia',
    'Africa/Tunis_Gafsa': '🇹🇳 Gafsa, Tunisia',
    'Africa/Tunis_Monastir': '🇹🇳 Monastir, Tunisia',
    'Africa/Tunis_Ben_Arous': '🇹🇳 Ben Arous, Tunisia',
    'Africa/Tunis_Kasserine': '🇹🇳 Kasserine, Tunisia',
    'Africa/Tunis_Medenine': '🇹🇳 Medenine, Tunisia',
    'Africa/Tunis_Nabeul': '🇹🇳 Nabeul, Tunisia',
    'Africa/Tunis_Tataouine': '🇹🇳 Tataouine, Tunisia',
    
    // Africa - North Africa - Algeria
    'Africa/Algiers': '🇩🇿 Algiers, Algeria',
    'Africa/Algiers_Oran': '🇩🇿 Oran, Algeria',
    'Africa/Algiers_Constantine': '🇩🇿 Constantine, Algeria',
    'Africa/Algiers_Batna': '🇩🇿 Batna, Algeria',
    'Africa/Algiers_Djelfa': '🇩🇿 Djelfa, Algeria',
    'Africa/Algiers_Setif': '🇩🇿 Sétif, Algeria',
    'Africa/Algiers_Sidi_Bel_Abbes': '🇩🇿 Sidi Bel Abbès, Algeria',
    'Africa/Algiers_Biskra': '🇩🇿 Biskra, Algeria',
    'Africa/Algiers_Tebessa': '🇩🇿 Tébessa, Algeria',
    'Africa/Algiers_El_Oued': '🇩🇿 El Oued, Algeria',
    'Africa/Algiers_Skikda': '🇩🇿 Skikda, Algeria',
    'Africa/Algiers_Tiaret': '🇩🇿 Tiaret, Algeria',
    'Africa/Algiers_Bejaia': '🇩🇿 Béjaïa, Algeria',
    'Africa/Algiers_Tlemcen': '🇩🇿 Tlemcen, Algeria',
    'Africa/Algiers_Ouargla': '🇩🇿 Ouargla, Algeria',
    'Africa/Algiers_Mostaganem': '🇩🇿 Mostaganem, Algeria',
    'Africa/Algiers_Bordj_Bou_Arreridj': '🇩🇿 Bordj Bou Arreridj, Algeria',
    'Africa/Algiers_Chlef': '🇩🇿 Chlef, Algeria',
    'Africa/Algiers_Medea': '🇩🇿 Médéa, Algeria',
    'Africa/Algiers_Tizi_Ouzou': '🇩🇿 Tizi Ouzou, Algeria',
    'Africa/Algiers_Bechar': '🇩🇿 Béchar, Algeria',
    'Africa/Algiers_Boumerdes': '🇩🇿 Boumerdès, Algeria',
    'Africa/Algiers_El_Eulma': '🇩🇿 El Eulma, Algeria',
    'Africa/Algiers_El_Khroub': '🇩🇿 El Khroub, Algeria',
    'Africa/Algiers_Souk_Ahras': '🇩🇿 Souk Ahras, Algeria',
    
    // Africa - North Africa - Libya
    'Africa/Tripoli': '🇱🇾 Tripoli, Libya',
    'Africa/Tripoli_Benghazi': '🇱🇾 Benghazi, Libya',
    'Africa/Tripoli_Misrata': '🇱🇾 Misrata, Libya',
    'Africa/Tripoli_Tarhuna': '🇱🇾 Tarhuna, Libya',
    'Africa/Tripoli_Al_Khums': '🇱🇾 Al Khums, Libya',
    'Africa/Tripoli_Zawiya': '🇱🇾 Zawiya, Libya',
    'Africa/Tripoli_Zliten': '🇱🇾 Zliten, Libya',
    'Africa/Tripoli_Ajdabiya': '🇱🇾 Ajdabiya, Libya',
    'Africa/Tripoli_Tobruk': '🇱🇾 Tobruk, Libya',
    'Africa/Tripoli_Sabha': '🇱🇾 Sabha, Libya',
    'Africa/Tripoli_Sirte': '🇱🇾 Sirte, Libya',
    'Africa/Tripoli_Gharyan': '🇱🇾 Gharyan, Libya',
    'Africa/Tripoli_Bayda': '🇱🇾 Bayda, Libya',
    'Africa/Tripoli_Derna': '🇱🇾 Derna, Libya',
    'Africa/Tripoli_Zuwara': '🇱🇾 Zuwara, Libya',
    
    // Africa - North Africa - Sudan
    'Africa/Khartoum': '🇸🇩 Khartoum, Sudan',
    'Africa/Khartoum_Omdurman': '🇸🇩 Omdurman, Sudan',
    'Africa/Khartoum_Khartoum_North': '🇸🇩 Khartoum North, Sudan',
    'Africa/Khartoum_Nyala': '🇸🇩 Nyala, Sudan',
    'Africa/Khartoum_Port_Sudan': '🇸🇩 Port Sudan, Sudan',
    'Africa/Khartoum_Kassala': '🇸🇩 Kassala, Sudan',
    'Africa/Khartoum_El_Obeid': '🇸🇩 El Obeid, Sudan',
    'Africa/Khartoum_Al_Qadarif': '🇸🇩 Al Qadarif, Sudan',
    'Africa/Khartoum_Wad_Madani': '🇸🇩 Wad Madani, Sudan',
    'Africa/Khartoum_El_Fasher': '🇸🇩 El Fasher, Sudan',
    'Africa/Khartoum_Kosti': '🇸🇩 Kosti, Sudan',
    'Africa/Khartoum_Sennar': '🇸🇩 Sennar, Sudan',
    'Africa/Khartoum_Zalingei': '🇸🇩 Zalingei, Sudan',
    'Africa/Khartoum_Geneina': '🇸🇩 Geneina, Sudan',
    'Africa/Khartoum_Dongola': '🇸🇩 Dongola, Sudan',
    
    // Africa - West Africa
    'Africa/Lagos': 'Lagos, Nigeria',
    'Africa/Accra': 'Accra, Ghana',
    'Africa/Dakar': 'Dakar, Senegal',
    'Africa/Abidjan': 'Abidjan, Ivory Coast',
    'Africa/Bamako': 'Bamako, Mali',
    'Africa/Ouagadougou': 'Ouagadougou, Burkina Faso',
    'Africa/Conakry': 'Conakry, Guinea',
    'Africa/Freetown': 'Freetown, Sierra Leone',
    'Africa/Monrovia': 'Monrovia, Liberia',
    
    // Africa - Central Africa
    'Africa/Kinshasa': 'Kinshasa, DR Congo',
    'Africa/Brazzaville': 'Brazzaville, Congo',
    'Africa/Douala': 'Douala, Cameroon',
    'Africa/Bangui': 'Bangui, Central African Republic',
    'Africa/Ndjamena': 'N\'Djamena, Chad',
    'Africa/Libreville': 'Libreville, Gabon',
    'Africa/Malabo': 'Malabo, Equatorial Guinea',
    
    // Africa - East Africa
    'Africa/Nairobi': 'Nairobi, Kenya',
    'Africa/Dar_es_Salaam': 'Dar es Salaam, Tanzania',
    'Africa/Kampala': 'Kampala, Uganda',
    'Africa/Kigali': 'Kigali, Rwanda',
    'Africa/Bujumbura': 'Bujumbura, Burundi',
    'Africa/Addis_Ababa': 'Addis Ababa, Ethiopia',
    'Africa/Djibouti': 'Djibouti City, Djibouti',
    'Africa/Mogadishu': 'Mogadishu, Somalia',
    'Indian/Antananarivo': '🇲🇬 Antananarivo, Madagascar',
    'Indian/Mauritius': '🇲🇺 Port Louis, Mauritius',
    
    // Africa - Southern Africa
    'Africa/Johannesburg': 'Johannesburg, South Africa',
    'Africa/Cape_Town': 'Cape Town, South Africa',
    'Africa/Harare': 'Harare, Zimbabwe',
    'Africa/Lusaka': 'Lusaka, Zambia',
    'Africa/Gaborone': 'Gaborone, Botswana',
    'Africa/Windhoek': 'Windhoek, Namibia',
    'Africa/Maseru': 'Maseru, Lesotho',
    'Africa/Mbabane': 'Mbabane, Eswatini',
    'Africa/Maputo': 'Maputo, Mozambique',
    
    // Oceania - Australia
    'Australia/Sydney': '🇦🇺 Sydney, Australia',
    'Australia/Melbourne': '🇦🇺 Melbourne, Australia',
    'Australia/Brisbane': '🇦🇺 Brisbane, Australia',
    'Australia/Perth': '🇦🇺 Perth, Australia',
    'Australia/Adelaide': '🇦🇺 Adelaide, Australia',
    'Australia/Darwin': '🇦🇺 Darwin, Australia',
    'Australia/Hobart': '🇦🇺 Hobart, Australia',
    'Australia/Sydney_Gold_Coast': '🇦🇺 Gold Coast, Australia',
    'Australia/Sydney_Newcastle': '🇦🇺 Newcastle, Australia',
    'Australia/Sydney_Wollongong': '🇦🇺 Wollongong, Australia',
    'Australia/Sydney_Canberra': '🇦🇺 Canberra, Australia',
    'Australia/Perth_Fremantle': '🇦🇺 Fremantle, Australia',
    'Australia/Brisbane_Townsville': '🇦🇺 Townsville, Australia',
    'Australia/Brisbane_Cairns': '🇦🇺 Cairns, Australia',
    'Australia/Adelaide_Mount_Gambier': '🇦🇺 Mount Gambier, Australia',
    'Australia/Darwin_Alice_Springs': '🇦🇺 Alice Springs, Australia',
    
    // Oceania - New Zealand
    'Pacific/Auckland': '🇳🇿 Auckland, New Zealand',
    'Pacific/Wellington': '🇳🇿 Wellington, New Zealand',
    'Pacific/Auckland_Christchurch': '🇳🇿 Christchurch, New Zealand',
    'Pacific/Auckland_Hamilton': '🇳🇿 Hamilton, New Zealand',
    'Pacific/Auckland_Tauranga': '🇳🇿 Tauranga, New Zealand',
    'Pacific/Auckland_Dunedin': '🇳🇿 Dunedin, New Zealand',
    'Pacific/Auckland_Palmerston_North': '🇳🇿 Palmerston North, New Zealand',
    'Pacific/Auckland_Napier': '🇳🇿 Napier, New Zealand',
    'Pacific/Auckland_Rotorua': '🇳🇿 Rotorua, New Zealand',
    'Pacific/Auckland_New_Plymouth': '🇳🇿 New Plymouth, New Zealand',
    
    // Oceania - Papua New Guinea
    'Pacific/Port_Moresby': '🇵🇬 Port Moresby, Papua New Guinea',
    'Pacific/Port_Moresby_Lae': '🇵🇬 Lae, Papua New Guinea',
    'Pacific/Port_Moresby_Mount_Hagen': '🇵🇬 Mount Hagen, Papua New Guinea',
    'Pacific/Port_Moresby_Madang': '🇵🇬 Madang, Papua New Guinea',
    'Pacific/Port_Moresby_Wewak': '🇵🇬 Wewak, Papua New Guinea',
    
    // Oceania - Fiji
    'Pacific/Fiji': '🇫🇯 Suva, Fiji',
    'Pacific/Fiji_Lautoka': '🇫🇯 Lautoka, Fiji',
    'Pacific/Fiji_Nadi': '🇫🇯 Nadi, Fiji',
    'Pacific/Fiji_Labasa': '🇫🇯 Labasa, Fiji',
    
    // Oceania - New Caledonia
    'Pacific/Noumea': '🇳🇨 Nouméa, New Caledonia',
    'Pacific/Noumea_Mont_Dore': '🇳🇨 Mont-Dore, New Caledonia',
    'Pacific/Noumea_Dumbea': '🇳🇨 Dumbéa, New Caledonia',
    
    // Oceania - French Polynesia
    'Pacific/Tahiti': '🇵🇫 Papeete, Tahiti',
    'Pacific/Marquesas': '🇵🇫 Marquesas Islands, French Polynesia',
    'Pacific/Gambier': '🇵🇫 Gambier Islands, French Polynesia',
    
    // Oceania - Samoa
    'Pacific/Apia': '🇼🇸 Apia, Samoa',
    
    // Oceania - American Samoa
    'Pacific/Pago_Pago': '🇦🇸 Pago Pago, American Samoa',
    
    // Oceania - Tonga
    'Pacific/Tongatapu': '🇹🇴 Nuku\'alofa, Tonga',
    
    // Oceania - Vanuatu
    'Pacific/Efate': '🇻🇺 Port Vila, Vanuatu',
    'Pacific/Efate_Luganville': '🇻🇺 Luganville, Vanuatu',
    
    // Oceania - Solomon Islands
    'Pacific/Guadalcanal': '🇸🇧 Honiara, Solomon Islands',
    'Pacific/Guadalcanal_Gizo': '🇸🇧 Gizo, Solomon Islands',
    'Pacific/Guadalcanal_Auki': '🇸🇧 Auki, Solomon Islands',
    
    // Oceania - Micronesia
    'Pacific/Chuuk': '🇫🇲 Weno, Chuuk',
    'Pacific/Pohnpei': '🇫🇲 Palikir, Pohnpei',
    'Pacific/Kosrae': '🇫🇲 Tofol, Kosrae',
    
    // Oceania - Marshall Islands
    'Pacific/Majuro': '🇲🇭 Majuro, Marshall Islands',
    'Pacific/Kwajalein': '🇲🇭 Kwajalein, Marshall Islands',
    
    // Oceania - Kiribati
    'Pacific/Tarawa': '🇰🇮 South Tarawa, Kiribati',
    'Pacific/Enderbury': '🇰🇮 Enderbury Island, Kiribati',
    'Pacific/Kiritimati': '🇰🇮 Kiritimati, Kiribati',
    
    // Oceania - Nauru
    'Pacific/Nauru': '🇳🇷 Yaren, Nauru',
    
    // Oceania - Tuvalu
    'Pacific/Funafuti': '🇹🇻 Funafuti, Tuvalu',
    
    // Oceania - Palau
    'Pacific/Palau': '🇵🇼 Ngerulmud, Palau',
    
    // Oceania - Guam
    'Pacific/Guam': '🇬🇺 Hagåtña, Guam',
    
    // Oceania - Northern Mariana Islands
    'Pacific/Saipan': '🇲🇵 Saipan, Northern Mariana Islands',
    
    // Oceania - Cook Islands
    'Pacific/Rarotonga': '🇨🇰 Avarua, Cook Islands',
    
    // Oceania - Niue
    'Pacific/Niue': '🇳🇺 Alofi, Niue',
    
    // Oceania - Tokelau
    'Pacific/Fakaofo': '🇹🇰 Fakaofo, Tokelau',
    
    // Oceania - Wallis and Futuna
    'Pacific/Wallis': '🇼🇫 Mata-Utu, Wallis and Futuna',
    
    // Caribbean Islands
    'America/Port_au_Prince': '🇭🇹 Port-au-Prince, Haiti',
    'America/Puerto_Rico': '🇵🇷 San Juan, Puerto Rico',
    'America/Barbados': '🇧🇧 Bridgetown, Barbados',
    'America/Martinique': '🇲🇶 Fort-de-France, Martinique',
    'America/Guadeloupe': '🇬🇵 Basse-Terre, Guadeloupe',
    'America/Curacao': '🇨🇼 Willemstad, Curaçao',
    'America/Aruba': '🇦🇼🦩 Oranjestad, Aruba',
    'America/Trinidad': '🇹🇹 Port of Spain, Trinidad and Tobago',
    'America/St_Vincent': '🇻🇨 Kingstown, Saint Vincent and the Grenadines',
    'America/Grenada': '🇬🇩 St. George\'s, Grenada',
    'America/St_Lucia': '🇱🇨 Castries, Saint Lucia',
    'America/Dominica': '🇩🇲 Roseau, Dominica',
    'America/Antigua': '🇦🇬 St. John\'s, Antigua and Barbuda',
    'America/St_Kitts': '🇰🇳 Basseterre, Saint Kitts and Nevis',
    'America/Montserrat': '🇲🇸 Plymouth, Montserrat',
    'America/Anguilla': '🇦🇮 The Valley, Anguilla',
    'America/St_Barthelemy': '🇧🇱 Gustavia, Saint Barthélemy',
    'America/St_Martin': '🇲🇫 Marigot, Saint Martin',
    'America/Tortola': '🇻🇬 Road Town, British Virgin Islands',
    'America/St_Thomas': '🇻🇮 Charlotte Amalie, US Virgin Islands',
    'Atlantic/Bermuda': '🇧🇲 Hamilton, Bermuda',
    'America/Cayman': '🇰🇾 George Town, Cayman Islands',
    'America/Turks_and_Caicos': '🇹🇨 Cockburn Town, Turks and Caicos',
    'America/Nassau': '🇧🇸 Nassau, Bahamas',
    
    // Additional Atlantic Islands
    'Atlantic/Cape_Verde': '🇨🇻 Praia, Cape Verde',
    'Atlantic/Madeira': '🇵🇹 Funchal, Madeira',
    'Atlantic/Faroe': '🇫🇴 Tórshavn, Faroe Islands',
    'Atlantic/St_Helena': '🇸🇭 Jamestown, Saint Helena',
    'Atlantic/South_Georgia': '🇬🇸 Grytviken, South Georgia',
    
    // Indian Ocean Islands
    'Indian/Reunion': '🇷🇪 Saint-Denis, Réunion',
    'Indian/Mayotte': '🇾🇹 Mamoudzou, Mayotte',
    'Indian/Comoro': '🇰🇲 Moroni, Comoros',
    'Indian/Mahe': '🇸🇨 Victoria, Seychelles',
    'Indian/Christmas': '🇨🇽 Flying Fish Cove, Christmas Island',
    'Indian/Cocos': '🇨🇨 West Island, Cocos Islands',
  };

  @override
  void initState() {
    super.initState();
    _detectCurrentTimezone();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        // Force rebuild to update clocks every second
      });
    });
  }

  void _detectCurrentTimezone() {
    // Try to detect user's current timezone
    final now = DateTime.now();
    final localTimezone = now.timeZoneName;
    
    // Simple mapping for common cases
    if (localTimezone.contains('PDT') || localTimezone.contains('PST')) {
      _leftTimezone = 'America/Los_Angeles';
    } else if (localTimezone.contains('EDT') || localTimezone.contains('EST')) {
      _leftTimezone = 'America/New_York';
    } else if (localTimezone.contains('CDT') || localTimezone.contains('CST')) {
      _leftTimezone = 'America/Chicago';
    }
    // Add more timezone detection logic as needed
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // First horizontal panel - Timezone Selection
          Container(
            height: 180,
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Left timezone selector
                Expanded(
                  child: _buildTimezoneSelector(
                    'Your Timezone',
                    _leftTimezone,
                    (value) => setState(() => _leftTimezone = value!),
                  ),
                ),
                const SizedBox(width: 16),
                // Right timezone selector
                Expanded(
                  child: _buildTimezoneSelector(
                    'Compare With',
                    _rightTimezone,
                    (value) => setState(() => _rightTimezone = value!),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          // Second horizontal panel - Time Comparison Table
          Expanded(
            child: _buildTimeComparisonTable(),
          ),
        ],
      ),
    );
  }

  Widget _buildTimezoneSelector(String title, String currentValue, ValueChanged<String?> onChanged) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 6),
            Flexible(
              child: SearchableDropdown(
                value: currentValue,
                items: _timezones,
                onChanged: onChanged,
                hint: 'Type to search cities...',
              ),
            ),
            const SizedBox(height: 8),
            // Live digital clock
            Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                _getCurrentTimeInTimezone(currentValue),
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeComparisonTable() {
    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Meeting Time Compatibility',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Green hours indicate when both timezones are in waking hours (07:00-23:59)',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _buildTimeGrid(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeGrid() {
    return SingleChildScrollView(
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(2),
          1: FlexColumnWidth(2),
          2: FlexColumnWidth(1),
        },
        border: TableBorder.all(color: Colors.grey.shade300),
        children: [
          // Header row
          TableRow(
            decoration: BoxDecoration(color: Colors.grey.shade100),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _timezones[_leftTimezone] ?? _leftTimezone,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _timezones[_rightTimezone] ?? _rightTimezone,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Status',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          // Time rows
          ..._generateTimeRows(),
        ],
      ),
    );
  }

  List<TableRow> _generateTimeRows() {
    final List<TableRow> rows = [];
    
    // Get actual timezone identifiers
    String leftActualTimezone = _getActualTimezone(_leftTimezone);
    String rightActualTimezone = _getActualTimezone(_rightTimezone);
    
    final leftLocation = tz.getLocation(leftActualTimezone);
    final rightLocation = tz.getLocation(rightActualTimezone);
    
    for (int hour = 0; hour < 24; hour++) {
      // Create a base time for today at the specified hour
      final now = DateTime.now();
      final baseTime = DateTime(now.year, now.month, now.day, hour, 0);
      
      // Convert to timezone-aware times
      final leftTime = tz.TZDateTime.from(baseTime, leftLocation);
      final rightTime = _convertToOtherTimezone(leftTime, rightLocation);
      
      // Check if both times are in waking hours (07:00-23:59)
      final leftIsAwake = leftTime.hour >= 7 && leftTime.hour <= 23;
      final rightIsAwake = rightTime.hour >= 7 && rightTime.hour <= 23;
      final bothAwake = leftIsAwake && rightIsAwake;
      
      rows.add(
        TableRow(
          decoration: BoxDecoration(
            color: bothAwake ? Colors.green.shade100 : Colors.red.shade100,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                DateFormat('HH:mm').format(leftTime),
                style: TextStyle(
                  color: bothAwake ? Colors.green.shade800 : Colors.red.shade800,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                DateFormat('HH:mm').format(rightTime),
                style: TextStyle(
                  color: bothAwake ? Colors.green.shade800 : Colors.red.shade800,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                bothAwake ? Icons.check_circle : Icons.cancel,
                color: bothAwake ? Colors.green.shade600 : Colors.red.shade600,
                size: 20,
              ),
            ),
          ],
        ),
      );
    }
    
    return rows;
  }

  tz.TZDateTime _convertToOtherTimezone(tz.TZDateTime time, tz.Location targetLocation) {
    return tz.TZDateTime.from(time, targetLocation);
  }

  String _getActualTimezone(String timezone) {
    // Map custom timezone IDs to actual timezone identifiers
    if (timezone.contains('_')) {
       if (timezone.startsWith('America/New_York_')) {
        return 'America/New_York';
      } else if (timezone.startsWith('America/Los_Angeles_')) {
        return 'America/Los_Angeles';
      } else if (timezone.startsWith('America/Sao_Paulo_')) {
        return 'America/Sao_Paulo';
      } else if (timezone.startsWith('America/La_Paz_')) {
        return 'America/La_Paz';
      } else if (timezone.startsWith('Asia/Kuala_Lumpur_')) {
        return 'Asia/Kuala_Lumpur';
      } else if (timezone.startsWith('Asia/Ho_Chi_Minh_')) {
        return 'Asia/Ho_Chi_Minh';
      } else if (timezone.startsWith('Asia/Phnom_Penh_')) {
        return 'Asia/Phnom_Penh';
      } else if (timezone.startsWith('Pacific/Port_Moresby_')) {
        return 'Pacific/Port_Moresby';
      }

      final regex = RegExp(r'([^\/]+)\/(.+)$');

      final match = regex.firstMatch(timezone);

      if (match == null) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Alert'),
            content: Text('Error with timezone: $timezone'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );

        return '';
      }

      final region = match.group(1); // "folder"
      final subRegion = match.group(2); // "file"

      return '$region/$subRegion';

    }

    return timezone;
  }

  String _getCurrentTimeInTimezone(String timezone) {
    try {
      String actualTimezone = _getActualTimezone(timezone);
      final location = tz.getLocation(actualTimezone);
      final now = tz.TZDateTime.now(location);
      return DateFormat('HH:mm:ss').format(now);
    } catch (e) {
      return '--:--:--';
    }
  }
}

class SearchableDropdown extends StatefulWidget {
  final String value;
  final Map<String, String> items;
  final ValueChanged<String?> onChanged;
  final String hint;

  const SearchableDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.hint,
  });

  @override
  State<SearchableDropdown> createState() => _SearchableDropdownState();
}

class _SearchableDropdownState extends State<SearchableDropdown> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<MapEntry<String, String>> _filteredItems = [];
  bool _isDropdownOpen = false;
  int _selectedIndex = -1;
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.items[widget.value] ?? '';
    _filteredItems = widget.items.entries.toList();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus) {
      _showDropdown();
    } else {
      // Add a small delay to allow onTap to execute before hiding
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted && !_focusNode.hasFocus) {
          _hideDropdown();
        }
      });
    }
  }

  void _filterItems(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredItems = widget.items.entries.toList();
      } else {
        _filteredItems = widget.items.entries
            .where((entry) => entry.value.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
      _selectedIndex = -1;
    });
    _updateOverlay();
  }

  void _showDropdown() {
    if (_isDropdownOpen) return;
    
    setState(() {
      _isDropdownOpen = true;
      _selectedIndex = -1;
    });

    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideDropdown() {
    if (!_isDropdownOpen) return;
    
    setState(() {
      _isDropdownOpen = false;
      _selectedIndex = -1;
    });
    
    _removeOverlay();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _updateOverlay() {
    _overlayEntry?.markNeedsBuild();
  }

  void _selectItem(MapEntry<String, String> item) {
    setState(() {
      _controller.text = item.value;
      _isDropdownOpen = false;
    });
    widget.onChanged(item.key);
    _removeOverlay();
    _focusNode.unfocus();
  }

  void _handleKeyPress(KeyEvent event) {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        setState(() {
          _selectedIndex = (_selectedIndex + 1).clamp(0, _filteredItems.length - 1);
        });
        _updateOverlay();
      } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        setState(() {
          _selectedIndex = (_selectedIndex - 1).clamp(-1, _filteredItems.length - 1);
        });
        _updateOverlay();
      } else if (event.logicalKey == LogicalKeyboardKey.enter) {
        if (_selectedIndex >= 0 && _selectedIndex < _filteredItems.length) {
          _selectItem(_filteredItems[_selectedIndex]);
        }
      } else if (event.logicalKey == LogicalKeyboardKey.escape) {
        _focusNode.unfocus();
      }
    }
  }

  OverlayEntry _createOverlayEntry() {
    RenderBox renderBox = context.findRenderObject() as RenderBox;
    Size size = renderBox.size;

    return OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0.0, size.height + 2.0),
          child: Material(
            elevation: 4.0,
            borderRadius: BorderRadius.circular(4.0),
            child: Container(
              constraints: const BoxConstraints(maxHeight: 200),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(4.0),
              ),
              child: _filteredItems.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text('No cities found'),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: _filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = _filteredItems[index];
                        final isSelected = index == _selectedIndex;
                        return Container(
                          color: isSelected ? Colors.blue.shade100 : null,
                          child: InkWell(
                            onTap: () {
                              _selectItem(item);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                              child: Text(
                                item.value,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isSelected ? Colors.blue.shade800 : null,
                                  fontWeight: isSelected ? FontWeight.w500 : null,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: _handleKeyPress,
        child: TextFormField(
          controller: _controller,
          focusNode: _focusNode,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            hintText: widget.hint,
            hintStyle: const TextStyle(fontSize: 12),
            suffixIcon: Icon(
              _isDropdownOpen ? Icons.arrow_drop_up : Icons.arrow_drop_down,
              size: 20,
            ),
          ),
          style: const TextStyle(fontSize: 12),
          onChanged: _filterItems,
          onTap: () {
            _controller.clear(); // Clear the text field when user clicks
            _filterItems(''); // Reset filter to show all items
            if (!_isDropdownOpen) {
              _showDropdown();
            }
          },
        ),
      ),
    );
  }
}
