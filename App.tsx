import React from 'react';
import { StatusBar } from 'react-native';
import MainScreen from './src/ui/MainScreen';

export default function App() {
  return (<><StatusBar barStyle="light-content" /><MainScreen /></>);
}
