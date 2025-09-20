import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UserRepository {
  final ApiService _apiService = ApiService();

  // Obtener todos los usuarios
  Future<List<User>> getUsers() async {
    try {
      final response = await _apiService.get('/users');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception('Error al obtener usuarios');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Obtener usuario por ID
  Future<User> getUserById(int id) async {
    try {
      final response = await _apiService.get('/users/$id');
      
      if (response.statusCode == 200) {
        return User.fromJson(response.data);
      } else {
        throw Exception('Error al obtener el usuario');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Crear nuevo usuario
  Future<User> createUser(User user) async {
    try {
      final response = await _apiService.post(
        '/users',
        data: user.toJson(),
      );
      
      if (response.statusCode == 201) {
        return User.fromJson(response.data);
      } else {
        throw Exception('Error al crear el usuario');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Actualizar usuario
  Future<User> updateUser(User user) async {
    try {
      final response = await _apiService.put(
        '/users/${user.id}',
        data: user.toJson(),
      );
      
      if (response.statusCode == 200) {
        return User.fromJson(response.data);
      } else {
        throw Exception('Error al actualizar el usuario');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Eliminar usuario
  Future<void> deleteUser(int id) async {
    try {
      final response = await _apiService.delete('/users/$id');
      
      if (response.statusCode != 200) {
        throw Exception('Error al eliminar el usuario');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}