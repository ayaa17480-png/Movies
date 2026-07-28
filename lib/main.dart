import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MoviesScreen(),
    );
  }
}

class Movie {
  final String title;

  Movie({required this.title});
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(title: json['title'] ?? '');
  }
}

class MovieApi {
  final Dio dio = Dio();

  Future<List<Movie>> getMovies() async {
    final response = await dio.get('https://api.themoviedb.org/3/movie/now_playing',
      queryParameters: {'api_key': '2f8845b6e0db5b48ed9fd472d44f3ee7'},);
    List movies = response.data['results'];
    return movies.map((movie) {
      return Movie.fromJson(movie);
    }).toList();
  }
}

class MoviesScreen extends StatelessWidget {
  MoviesScreen({super.key});

  final MovieApi mov = MovieApi();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Current Movies')),
      body: FutureBuilder(future: mov.getMovies(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final movies = snapshot.data!;
            return ListView.builder(itemCount: movies.length, itemBuilder: (context, index) {
                return ListTile(title: Text(movies[index].title),);
              },
            );
          }

          return Center(child: CircularProgressIndicator(),
          );},
      ),
    );
  }
}