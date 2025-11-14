import 'package:flutter_test/flutter_test.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/http_response_return.dart';
import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/data/datasource/remote/implementations/get_all_todo_datasource_imp.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks/mock_http_service.dart';

void main() {
  late MockHttpService mockHttp;
  late GetAllTodoDatasourceImp datasource;

  setUp(() {
    mockHttp = MockHttpService();
    datasource = GetAllTodoDatasourceImp(mockHttp);
  });

  test(
    'Deve retornar uma lista de TodoEntity quando HttpService retornar sucesso',
    () async {
      final mockResponse = HttpResponseReturn(
        data: [
          {
            "userId": 1,
            "id": 1,
            "title": "Assistir um filme",
            "completed": false,
          },
          {
            "userId": 2,
            "id": 2,
            "title": "Estudar Flutter",
            "completed": false,
          },
        ],
        statusCode: 200,
        success: true,
      );

      when(
        () => mockHttp.get(url: any(named: 'url')),
      ).thenAnswer((_) async => mockResponse);

      final result = await datasource();

      expect(result, isA<Success>());

      final lista = (result as Success).data;

      expect(lista.length, 2);
      expect(lista[0].title, "Assistir um filme");
      expect(lista[1].completed, false);
    },
  );

  test('Deve retornar Failure quando o HttpService lançar exceção', () async {
    // ARRANGE
    when(
      () => mockHttp.get(url: any(named: 'url')),
    ).thenThrow(Exception("erro"));

    final result = await datasource();

    expect(result, isA<Failure>());
  });
}
