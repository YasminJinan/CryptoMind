class CoinModel {
  final String id;
  final String symbol;
  final String name;
  final String? image;
  final double priceUsd;
  final double marketCapUsd;
  final double volume24hUsd;
  final double percentChange24h;

  CoinModel({
    required this.id,
    required this.symbol,
    required this.name,
    this.image,
    required this.priceUsd,
    required this.marketCapUsd,
    required this.volume24hUsd,
    required this.percentChange24h,
  });

  factory CoinModel.fromJson(Map<String, dynamic> json) {
    return CoinModel(
      id: json['id'] ?? '',
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      image: json['logo'] ?? '',
      priceUsd: (json['quotes']?['USD']?['price'] ?? 0).toDouble(),
      marketCapUsd: (json['quotes']?['USD']?['market_cap'] ?? 0).toDouble(),
      volume24hUsd: (json['quotes']?['USD']?['volume_24h'] ?? 0).toDouble(),
      percentChange24h:
          (json['quotes']?['USD']?['percent_change_24h'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'name': name,
      'image': image,
      'priceUsd': priceUsd,
      'marketCapUsd': marketCapUsd,
      'volume24hUsd': volume24hUsd,
      'percentChange24h': percentChange24h,
    };
  }
}
