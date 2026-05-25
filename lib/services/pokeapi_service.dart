import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import '../models/pokemon.dart';

class PokeApiService {
  static const String baseUrl = 'https://pokeapi.co/api/v2';

  static Future<List<PokemonListItem>> getInitialPokemonList() async {
    try {
      final url = Uri.parse('$baseUrl/pokemon?limit=20');

      final response = await http.get(url).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Tempo limite excedido'),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final results = json['results'] as List;
        
        return results
            .map((item) => PokemonListItem.fromJson(item))
            .toList();
      } else {
        throw Exception('Erro ao buscar lista: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Sem conexão com a internet');
    } catch (e) {
      rethrow;
    }
  }

  static Future<Pokemon> getPokemonDetails(String nameOrId) async {
    try {
      final query = nameOrId.toLowerCase().trim();
      final url = Uri.parse('$baseUrl/pokemon/$query');

      final response = await http.get(url).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Tempo limite excedido'),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return Pokemon.fromJson(json);
      } else if (response.statusCode == 404) {
        throw Exception('Pokémon não encontrado');
      } else {
        throw Exception('Erro ao buscar dados: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Sem conexão com a internet');
    } catch (e) {
      rethrow;
    }
  }

  static Future<Pokemon> getPokemonDetailsFromUrl(String url) async {
    try {
      final response = await http.get(Uri.parse(url)).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Tempo limite excedido'),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return Pokemon.fromJson(json);
      } else {
        throw Exception('Erro ao buscar dados: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Sem conexão com a internet');
    } catch (e) {
      rethrow;
    }
  }
}
