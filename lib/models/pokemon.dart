class Pokemon {
  final int id;
  final String name;
  final String imageUrl;

  Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final sprites = json['sprites'] ?? {};
    final imageUrl = sprites['front_default'] ?? 
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/pokemon/other/official-artwork/1.png';
    
    return Pokemon(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Desconhecido',
      imageUrl: imageUrl,
    );
  }
}

class PokemonListItem {
  final String name;
  final String url;

  PokemonListItem({
    required this.name,
    required this.url,
  });

  int get id {
    return int.parse(url.split('/').where((s) => s.isNotEmpty).last);
  }

  factory PokemonListItem.fromJson(Map<String, dynamic> json) {
    return PokemonListItem(
      name: json['name'] ?? 'Desconhecido',
      url: json['url'] ?? '',
    );
  }
}
