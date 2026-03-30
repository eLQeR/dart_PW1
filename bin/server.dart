import 'dart:convert';
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';
import 'package:lab1_dart/calculator.dart';

Response _jsonResponse(Object data) =>
    Response.ok(jsonEncode(data), headers: {'Content-Type': 'application/json'});

Response _errorResponse(String msg, [int code = 400]) =>
    Response(code, body: jsonEncode({'error': msg}), headers: {'Content-Type': 'application/json'});

Future<Response> _handleTask1(Request req) async {
  try {
    final body = jsonDecode(await req.readAsString()) as Map<String, dynamic>;
    final input = Task1Input.fromJson(body);
    final err = input.validate();
    if (err != null) return _errorResponse(err);
    return _jsonResponse(calcTask1(input).toJson());
  } catch (e) {
    return _errorResponse('Невірний формат даних: $e');
  }
}

Future<Response> _handleTask2(Request req) async {
  try {
    final body = jsonDecode(await req.readAsString()) as Map<String, dynamic>;
    final input = Task2Input.fromJson(body);
    final err = input.validate();
    if (err != null) return _errorResponse(err);
    return _jsonResponse(calcTask2(input).toJson());
  } catch (e) {
    return _errorResponse('Невірний формат даних: $e');
  }
}

Response _serveStatic(Request req) {
  final file = File('web/${req.url.path.isEmpty ? "index.html" : req.url.path}');
  if (!file.existsSync()) return Response.notFound('Not found');
  final ext = file.path.split('.').last;
  final ct = {'html': 'text/html; charset=utf-8', 'css': 'text/css', 'js': 'application/javascript'}[ext] ?? 'application/octet-stream';
  return Response.ok(file.readAsBytesSync(), headers: {'Content-Type': ct});
}

void main() async {
  final port = int.parse(Platform.environment['PORT'] ?? '8081');
  final router = Router()
    ..post('/api/task1', _handleTask1)
    ..post('/api/task2', _handleTask2)
    ..get('/<path|.*>', _serveStatic);

  final server = await io.serve(router.call, InternetAddress.anyIPv4, port);
  print('Сервер запущено на http://localhost:${server.port}');
}
