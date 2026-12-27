import '../models/spiritual_models.dart';

class CitiesData {
  static const List<CityPreset> presets = [
    CityPreset(name: 'Lahore', country: 'Pakistan', lat: 31.5204, lng: 74.3587, defaultMethod: 'karachi'),
    CityPreset(name: 'Karachi', country: 'Pakistan', lat: 24.8607, lng: 67.0011, defaultMethod: 'karachi'),
    CityPreset(name: 'Islamabad', country: 'Pakistan', lat: 33.6844, lng: 73.0479, defaultMethod: 'karachi'),
    CityPreset(name: 'Makkah', country: 'Saudi Arabia', lat: 21.4225, lng: 39.8262, defaultMethod: 'umm_al_qura'),
    CityPreset(name: 'Madinah', country: 'Saudi Arabia', lat: 24.4672, lng: 39.6111, defaultMethod: 'umm_al_qura'),
    CityPreset(name: 'Brussels', country: 'Belgium', lat: 50.8503, lng: 4.3517, defaultMethod: 'mwl'),
    CityPreset(name: 'London', country: 'United Kingdom', lat: 51.5072, lng: -0.1276, defaultMethod: 'mwl'),
    CityPreset(name: 'Paris', country: 'France', lat: 48.8566, lng: 2.3522, defaultMethod: 'mwl'),
    CityPreset(name: 'Istanbul', country: 'Turkey', lat: 41.0082, lng: 28.9784, defaultMethod: 'turkey'),
    CityPreset(name: 'Dubai', country: 'UAE', lat: 25.2048, lng: 55.2708, defaultMethod: 'dubai'),
    CityPreset(name: 'Delhi', country: 'India', lat: 28.6139, lng: 77.2090, defaultMethod: 'karachi'),
    CityPreset(name: 'Cairo', country: 'Egypt', lat: 30.0444, lng: 31.2357, defaultMethod: 'egypt'),
    CityPreset(name: 'New York', country: 'USA', lat: 40.7128, lng: -74.0060, defaultMethod: 'isna'),
    CityPreset(name: 'Toronto', country: 'Canada', lat: 43.6532, lng: -79.3832, defaultMethod: 'isna'),
    CityPreset(name: 'Kuala Lumpur', country: 'Malaysia', lat: 3.1390, lng: 101.6869, defaultMethod: 'singapore'),
  ];
}
