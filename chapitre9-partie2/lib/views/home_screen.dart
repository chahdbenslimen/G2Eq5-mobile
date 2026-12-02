
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../controllers/post_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  late PostController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PostController();
  }

  // Submit the form
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final title = _titleController.text;
      final body = _bodyController.text;

      _controller.createPost(title, body);

      _titleController.clear();
      _bodyController.clear();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Posts MVC'),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),

          body: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                // FORM
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Title',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a title';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 10),

                      TextFormField(
                        controller: _bodyController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Content',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter content';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 15),

                      ElevatedButton(
                        onPressed: _controller.isLoading
                            ? null
                            : _submitForm,
                        child: _controller.isLoading
                            ? const CircularProgressIndicator()
                            : const Text('Create Post'),
                      ),

                      // SUCCESS OR ERROR MESSAGE
                      if (_controller.message != null)
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            _controller.message!,
                            style: TextStyle(
                              color: _controller.isSuccess
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const Divider(height: 30),

                const Text(
                  'Posts List',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // GET POSTS
                Expanded(
                  child: FutureBuilder<List<Post>>(
                    future: _controller.postsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            'Error: ${snapshot.error}',
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      }

                      if (!snapshot.hasData ||
                          snapshot.data!.isEmpty) {
                        return const Center(
                          child: Text('No posts found'),
                        );
                      }

                      final posts = snapshot.data!;

                      return ListView.builder(
                        itemCount: posts.length,
                        itemBuilder: (context, index) {
                          final post = posts[index];

                          return Card(
                            margin: const EdgeInsets.symmetric(
                              vertical: 5,
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text('${post.id}'),
                              ),
                              title: Text(
                                post.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(post.body),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
