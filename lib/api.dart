import 'package:http/http.dart' as http;
import 'dart:convert';
import 'config/keys.dart';

import 'model/video.dart';


const URL_BASE = 'https://www.googleapis.com/youtube/v3/';

class Api {

  Future<List<Video>> pesquisar(String pesquisar) async{
    http.Response response = await http.get(
        Uri.parse('${URL_BASE}search?part=snippet&type=video&maxResults=20&order=date&key=$CHAVE_YOUTUBE_API&channelId=$ID_CANAL&q=$pesquisar')
    );

    if(response.statusCode == 200){

      Map<String, dynamic> dadosJson = jsonDecode(response.body);

      List<Video> videos = (dadosJson['items'] as List)
          .map<Video>((item) => Video.fromJson(item))
          .toList();

      return videos;

    }else{
      throw Exception('Erro ao carregar vídeos: ${response.statusCode}');
    }
  }

}

