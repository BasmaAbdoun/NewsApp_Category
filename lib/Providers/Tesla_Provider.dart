import 'package:flutter/cupertino.dart';
import '../Models/News_Model.dart';
import '../Services/Tesla_Services.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? newsModel;

  Future<void> fetchData({required String category}) async {
    newsModel = await NewsService.gitService(category: category);
    notifyListeners();
  }
}
