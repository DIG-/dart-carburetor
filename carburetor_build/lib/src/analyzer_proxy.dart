import 'package:analyzer/dart/element/element2.dart';
import 'package:analyzer/dart/element/type.dart';

typedef ProxyElement = Element2;
typedef ProxyClassElement = ClassElement2;
typedef ProxyConstructorElement = ConstructorElement2;
typedef ProxyExecutableElement = ExecutableElement2;
typedef ProxyLibraryElement = LibraryElement2;
typedef ProxyInstanceElement = InstanceElement2;
typedef ProxyInterfaceType = InterfaceType;
typedef ProxyMethodElement = MethodElement2;
typedef ProxyDartType = DartType;

extension ProxyClassElementExtension on ProxyClassElement {
  List<ProxyConstructorElement> get constructorsProxy => constructors2;
  Iterable<ProxyInterfaceType> get interfacesProxy => allSupertypes;
}

extension ProxyElementExtension on ProxyElement {
  String? get nameProxy => name3;
  ProxyLibraryElement? get libraryProxy => library2;
}

extension ProxyInstanceElementExtension on ProxyInstanceElement {
  List<ProxyMethodElement> get methodsProxy => methods2;
}

extension ProxyDartTypeExtension on DartType {
  ProxyElement? get elementProxy => element3;
}

extension ProxyInterfaceTypeExtension on ProxyInterfaceType {
  ProxyElement get elementProxy => element3;
}
