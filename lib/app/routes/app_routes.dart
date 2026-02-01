part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const HOME = _Paths.HOME;
  static const ADD_PROJECT = _Paths.ADD_PROJECT;
  static const PROJECT_LIST = _Paths.PROJECT_LIST;
  static const CALCULATOR = _Paths.CALCULATOR;
  static const QUOTATION = _Paths.QUOTATION;
  static const PROJECT = _Paths.PROJECT;
 
}

abstract class _Paths {
  _Paths._();

  static const HOME = '/home';
  static const ADD_PROJECT = '/add-project';
  static const PROJECT_LIST = '/project-list';
  static const CALCULATOR = '/calculator';
  static const QUOTATION = '/quotation';
  static const PROJECT = '/project';

}
