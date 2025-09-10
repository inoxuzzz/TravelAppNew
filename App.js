import React from 'react';
import { StyleSheet, Text, View, ScrollView, TouchableOpacity, Alert } from 'react-native';
import { StatusBar } from 'expo-status-bar';
import { Ionicons } from '@expo/vector-icons';

export default function App() {
  const [places] = React.useState([
    { name: 'Restaurant Le Château', type: 'restaurant', icon: 'restaurant' },
    { name: 'Bar Le Central', type: 'bar', icon: 'wine' },
    { name: 'Club Le Palace', type: 'club', icon: 'musical-notes' },
    { name: 'Café du Théâtre', type: 'café', icon: 'cafe' },
    { name: 'Restaurant La Tourbillon', type: 'restaurant', icon: 'restaurant' },
    { name: 'Bar Le Rhône', type: 'bar', icon: 'wine' },
    { name: 'Club Le Privé', type: 'club', icon: 'musical-notes' },
    { name: 'Café des Arts', type: 'café', icon: 'cafe' },
  ]);

  const handlePlacePress = (place) => {
    Alert.alert(
      place.name,
      `Type: ${place.type}\n\nLieu cool à découvrir à Sion !`,
      [{ text: 'OK' }]
    );
  };

  const getIconColor = (type) => {
    switch (type) {
      case 'restaurant': return '#E74C3C';
      case 'bar': return '#F39C12';
      case 'club': return '#9B59B6';
      case 'café': return '#8E44AD';
      default: return '#34495E';
    }
  };

  return (
    <View style={styles.container}>
      <StatusBar style="light" />
      
      {/* Header */}
      <View style={styles.header}>
        <Text style={styles.title}>TravelApp Sion</Text>
        <Text style={styles.subtitle}>Lieux cool à découvrir</Text>
      </View>

      {/* Places List */}
      <ScrollView style={styles.placesContainer}>
        {places.map((place, index) => (
          <TouchableOpacity 
            key={index} 
            style={styles.placeCard}
            onPress={() => handlePlacePress(place)}
          >
            <View style={styles.placeIcon}>
              <Ionicons 
                name={place.icon} 
                size={30} 
                color={getIconColor(place.type)} 
              />
            </View>
            <View style={styles.placeInfo}>
              <Text style={styles.placeName}>{place.name}</Text>
              <Text style={styles.placeType}>{place.type}</Text>
            </View>
            <Ionicons name="chevron-forward" size={20} color="#BDC3C7" />
          </TouchableOpacity>
        ))}
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#F8F9FA',
  },
  header: {
    backgroundColor: '#2C3E50',
    paddingTop: 50,
    paddingBottom: 20,
    paddingHorizontal: 20,
    alignItems: 'center',
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    color: 'white',
    marginBottom: 5,
  },
  subtitle: {
    fontSize: 16,
    color: '#BDC3C7',
  },
  placesContainer: {
    flex: 1,
    paddingHorizontal: 15,
    paddingTop: 15,
  },
  placeCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: 'white',
    padding: 15,
    marginBottom: 10,
    borderRadius: 10,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  placeIcon: {
    width: 50,
    height: 50,
    borderRadius: 25,
    backgroundColor: '#F8F9FA',
    justifyContent: 'center',
    alignItems: 'center',
    marginRight: 15,
  },
  placeInfo: {
    flex: 1,
  },
  placeName: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#2C3E50',
    marginBottom: 5,
  },
  placeType: {
    fontSize: 14,
    color: '#7F8C8D',
    textTransform: 'capitalize',
  },
});