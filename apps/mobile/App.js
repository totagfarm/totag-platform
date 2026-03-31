import React, { useState } from 'react';
import { SafeAreaView, Text, TextInput, TouchableOpacity, View } from 'react-native';

export default function App() {
  const [queue, setQueue] = useState([]);
  const [community, setCommunity] = useState('');
  const [update, setUpdate] = useState('');

  const addOffline = () => {
    const item = { community, update, ts: new Date().toISOString(), status: 'queued' };
    setQueue((q) => [...q, item]);
    setCommunity('');
    setUpdate('');
  };

  return (
    <SafeAreaView style={{ flex: 1, backgroundColor: '#101418', padding: 16 }}>
      <Text style={{ color: '#fff', fontSize: 24, fontWeight: '700' }}>CLISPConnect Field Reporter</Text>
      <Text style={{ color: '#a0aec0', marginBottom: 16 }}>Offline-first weekly reporting</Text>
      <TextInput value={community} onChangeText={setCommunity} placeholder="Community" placeholderTextColor="#888" style={{ backgroundColor: '#1f2937', color: '#fff', padding: 12, borderRadius: 10, marginBottom: 10 }} />
      <TextInput value={update} onChangeText={setUpdate} placeholder="Project/security/health update" placeholderTextColor="#888" style={{ backgroundColor: '#1f2937', color: '#fff', padding: 12, borderRadius: 10, marginBottom: 10 }} />
      <TouchableOpacity onPress={addOffline} style={{ backgroundColor: '#0A3D91', padding: 12, borderRadius: 10 }}>
        <Text style={{ color: '#fff', textAlign: 'center', fontWeight: '700' }}>Save Offline</Text>
      </TouchableOpacity>
      <View style={{ marginTop: 20 }}>
        {queue.map((item, i) => (
          <View key={i} style={{ backgroundColor: '#111827', borderColor: '#374151', borderWidth: 1, borderRadius: 10, padding: 10, marginBottom: 8 }}>
            <Text style={{ color: '#fff' }}>{item.community}</Text>
            <Text style={{ color: '#9ca3af' }}>{item.update}</Text>
            <Text style={{ color: '#34d399' }}>{item.status}</Text>
          </View>
        ))}
      </View>
    </SafeAreaView>
  );
}
