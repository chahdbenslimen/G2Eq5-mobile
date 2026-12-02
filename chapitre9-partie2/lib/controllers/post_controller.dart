
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/post_service.dart';

class PostController extends ChangeNotifier {
  final PostService _postService = PostService();

  late Future<List<Post>> postsFuture;

  bool isLoading = false;
  String? message;
  bool isSuccess = false;

  // Initialize the posts list
  PostController() {
    postsFuture = _postService.fetchPosts();
  }

  // Reload posts
  void loadPosts() {
    postsFuture = _postService.fetchPosts();
    notifyListeners();
  }

  // Create a new post
  Future<void> createPost(String title, String body) async {
    isLoading = true;
    message = null;
    notifyListeners();

    try {
      final newPost = await _postService.createPost(title, body);

      message = 'Post created successfully!';
      isSuccess = true;

      // Add the new post to the displayed list
      postsFuture = postsFuture.then((posts) {
        return [newPost, ...posts];
      });

    } catch (e) {
      message = 'Error: $e';
      isSuccess = false;

    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
