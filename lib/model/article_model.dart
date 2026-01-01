class Articles {
  String? author;
  String? title;
  String? description;
  String? urlToImage;
  String? publishedAt;

  Articles(
      {
        this.author,
        this.title,
        this.description,
        this.urlToImage,
        this.publishedAt,
      });

  factory Articles.fromJson(Map<String, dynamic> json) {
    return Articles(

      title: json["title"],
      urlToImage: json["urlToImage"],
      description: json["description"],
      author: json["author"],
      publishedAt: json["publishedAt"],

    );
  }
}