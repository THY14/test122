import 'package:re_exam/models/restaurant_comment.dart';

import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments = [];
 
  Restaurant({required this.name, required this.address, required this.type});

  void addcomments (RestaurantComment c) => comments.add(c);
  double getCommentAverage() {
    if (comments.isEmpty) return 0;
    return comments.fold<double>(0, (p, c) => p + c.stars) / comments.length;
  }
 bool get hasComments  =>  comments.isNotEmpty;
}
