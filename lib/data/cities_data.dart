import '../models/spiritual_models.dart';

class CitiesData {
  static const List<CityPreset> presets = [
    CityPreset(name: 'Lahore', country: 'Pakistan', lat: 31.5204, lng: 74.3587, defaultMethod: 'karachi'),
    CityPreset(name: 'Karachi', country: 'Pakistan', lat: 24.8607, lng: 67.0011, defaultMethod: 'karachi'),
    CityPreset(name: 'Islamabad', country: 'Pakistan', lat: 33.6844, lng: 73.0479, defaultMethod: 'karachi'),
    CityPreset(name: 'Rawalpindi', country: 'Pakistan', lat: 33.5651, lng: 73.0169, defaultMethod: 'karachi'),
    CityPreset(name: 'Faisalabad', country: 'Pakistan', lat: 31.4504, lng: 73.1350, defaultMethod: 'karachi'),
    CityPreset(name: 'Multan', country: 'Pakistan', lat: 30.1575, lng: 71.5249, defaultMethod: 'karachi'),
    CityPreset(name: 'Peshawar', country: 'Pakistan', lat: 34.0151, lng: 71.5249, defaultMethod: 'karachi'),
    CityPreset(name: 'Makkah', country: 'Saudi Arabia', lat: 21.4225, lng: 39.8262, defaultMethod: 'umm_al_qura'),
    CityPreset(name: 'Madinah', country: 'Saudi Arabia', lat: 24.4672, lng: 39.6111, defaultMethod: 'umm_al_qura'),
    CityPreset(name: 'Riyadh', country: 'Saudi Arabia', lat: 24.7136, lng: 46.6753, defaultMethod: 'umm_al_qura'),
    CityPreset(name: 'Dubai', country: 'UAE', lat: 25.2048, lng: 55.2708, defaultMethod: 'dubai'),
    CityPreset(name: 'Doha', country: 'Qatar', lat: 25.2854, lng: 51.5310, defaultMethod: 'umm_al_qura'),
    CityPreset(name: 'Brussels', country: 'Belgium', lat: 50.8503, lng: 4.3517, defaultMethod: 'mwl'),
    CityPreset(name: 'London', country: 'United Kingdom', lat: 51.5072, lng: -0.1276, defaultMethod: 'mwl'),
    CityPreset(name: 'Birmingham', country: 'United Kingdom', lat: 52.4862, lng: -1.8904, defaultMethod: 'mwl'),
    CityPreset(name: 'Paris', country: 'France', lat: 48.8566, lng: 2.3522, defaultMethod: 'mwl'),
    CityPreset(name: 'Berlin', country: 'Germany', lat: 52.5200, lng: 13.4050, defaultMethod: 'mwl'),
    CityPreset(name: 'Istanbul', country: 'Turkey', lat: 41.0082, lng: 28.9784, defaultMethod: 'turkey'),
    CityPreset(name: 'Delhi', country: 'India', lat: 28.6139, lng: 77.2090, defaultMethod: 'karachi'),
    CityPreset(name: 'Mumbai', country: 'India', lat: 19.0760, lng: 72.8777, defaultMethod: 'karachi'),
    CityPreset(name: 'Dhaka', country: 'Bangladesh', lat: 23.8103, lng: 90.4125, defaultMethod: 'karachi'),
    CityPreset(name: 'Cairo', country: 'Egypt', lat: 30.0444, lng: 31.2357, defaultMethod: 'egypt'),
    CityPreset(name: 'New York', country: 'USA', lat: 40.7128, lng: -74.0060, defaultMethod: 'isna'),
    CityPreset(name: 'Chicago', country: 'USA', lat: 41.8781, lng: -87.6298, defaultMethod: 'isna'),
    CityPreset(name: 'Toronto', country: 'Canada', lat: 43.6532, lng: -79.3832, defaultMethod: 'isna'),
    CityPreset(name: 'Kuala Lumpur', country: 'Malaysia', lat: 3.1390, lng: 101.6869, defaultMethod: 'singapore'),
    CityPreset(name: 'Jakarta', country: 'Indonesia', lat: -6.2088, lng: 106.8456, defaultMethod: 'singapore'),
    CityPreset(name: 'Sydney', country: 'Australia', lat: -33.8688, lng: 151.2093, defaultMethod: 'mwl'),
  ];
}
