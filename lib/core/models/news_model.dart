class NewsArticle {
  final String? title;
  final String? description;
  final String? url;
  final String? content;
  final String? urlToImage;
  final String? publishedAt;
  final Source? source;

  NewsArticle({
    required this.title,
    required this.description, 
    required this.content,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.source,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
  return NewsArticle(
    title: json['title'],
    description: json['description'],
    url: json['url'],
    content: json['content'],
    urlToImage: json['urlToImage'],
    publishedAt: json['publishedAt'],
    source: json['source'] != null? Source.fromJson(json['source']) : null,
  );
}

Map<String, dynamic> toJson() {
  return {
    'title': title,
    'description' : description,
    'url' : url,
    'content' : content,
    'urlToImage' : urlToImage,
    'publishedAt' : publishedAt,
    'source' : source?.toJson(),
  };
}
}

class Source {
  final String? id;
  final String? name;

  Source({this.id, this.name});

// berfungsi untuk merapihkan format data yang didapatkan dari server
// yang awalnya bertipe data .json menjadi data yang di mengerti oleh bahasa pemograman yang di gunakan
  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

}


