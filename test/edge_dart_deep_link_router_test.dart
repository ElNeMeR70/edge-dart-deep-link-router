import 'package:test/test.dart';
import 'package:edge_dart_deep_link_router/edge_dart_deep_link_router.dart';

void main() {
  test('edge-dart-deep-link-router core behavior', () {
    expect(matchRoute('/orders/:id', '/orders/42')?['id'], equals('42'));
  });
}
