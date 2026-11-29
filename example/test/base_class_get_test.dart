import 'package:example/example.dart';
import 'package:test/test.dart';

void main() {
  group('Get with Base Class Type', () {
    test('get<SampleBaseClass>() returns SampleClass instance', () {
      final baseInstance = SampleModule.instance.get<SampleBaseClass>();
      final directInstance = SampleModule.instance.get<SampleClass>();
      
      // Should be the same instance type
      expect(baseInstance, isA<SampleClass>());
      expect(directInstance, isA<SampleClass>());
      
      // Should return a SampleClass, not just any SampleBaseClass
      expect(baseInstance, isA<SampleBaseClass>());
    });

    test('get<SampleBaseClass>() returns different instance each call', () {
      final a = SampleModule.instance.get<SampleBaseClass>();
      final b = SampleModule.instance.get<SampleBaseClass>();
      
      // Each call should return a different instance (not a singleton)
      expect(a, isNot(same(b)));
    });

    test('get<SampleBaseClass>() and get<SampleClass>() return different instances', () {
      final baseInstance = SampleModule.instance.get<SampleBaseClass>();
      final directInstance = SampleModule.instance.get<SampleClass>();
      
      // Should be different instances
      expect(baseInstance, isNot(same(directInstance)));
    });

    test('get<SampleAsyncBaseClass>() returns SampleAsyncClass implementation', () async {
      final baseInstance = await SampleModule.instance.getAsync<SampleAsyncBaseClass>();
      final directInstance = await SampleModule.instance.getAsync<SampleAsyncClass>();
      
      // Should be the same instance type
      expect(baseInstance, isA<SampleAsyncClass>());
      expect(directInstance, isA<SampleAsyncClass>());
      
      // Should return a SampleAsyncClass, not just any SampleAsyncBaseClass
      expect(baseInstance, isA<SampleAsyncBaseClass>());
    });

    test('getAsync<SampleAsyncBaseClass>() returns different instance each call', () async {
      final a = await SampleModule.instance.getAsync<SampleAsyncBaseClass>();
      final b = await SampleModule.instance.getAsync<SampleAsyncBaseClass>();
      
      // Each call should return a different instance (not a singleton)
      expect(a, isNot(same(b)));
    });

    test('getAsync<SampleAsyncBaseClass>() and getAsync<SampleAsyncClass>() return different instances', () async {
      final baseInstance = await SampleModule.instance.getAsync<SampleAsyncBaseClass>();
      final directInstance = await SampleModule.instance.getAsync<SampleAsyncClass>();
      
      // Should be different instances
      expect(baseInstance, isNot(same(directInstance)));
    });

    test('get<SampleBaseClass>() casts to correct type', () {
      final baseInstance = SampleModule.instance.get<SampleBaseClass>();
      
      // Should be able to cast to the concrete implementation
      expect(baseInstance, isA<SampleClass>());
      final concreteInstance = baseInstance as SampleClass;
      expect(concreteInstance.child, isA<SampleSingletonClass>());
      expect(concreteInstance.dummy, isA<DummyClass>());
    });

    test('getAsync<SampleAsyncBaseClass>() casts to correct type', () async {
      final baseInstance = await SampleModule.instance.getAsync<SampleAsyncBaseClass>();
      
      // Should be able to cast to the concrete implementation
      expect(baseInstance, isA<SampleAsyncClass>());
      final concreteInstance = baseInstance as SampleAsyncClass;
      expect(concreteInstance.child, isA<SampleSingletonClass>());
      expect(concreteInstance.child2, isA<SampleAsyncSingletonClass>());
    });
  });
}
