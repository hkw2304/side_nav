import '../models/menu_item_model.dart';
import '../data/menu_data.dart';
import '../routes/menu_router_handler.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  late List<MenuItemModel> _menuItems;

  /// 초기화
  void initialize() {
    _menuItems = MenuData.getMenuItems();
  }

  /// 모든 메뉴 아이템 반환
  List<MenuItemModel> getMenuItems() {
    return _menuItems;
  }

  /// 인덱스로 메뉴 아이템 찾기
  MenuItemModel? getMenuItemByIndex(int index) {
    try {
      return _menuItems.firstWhere((item) => item.index == index);
    } catch (e) {
      return null;
    }
  }

  /// 메뉴 타입으로 메뉴 아이템 찾기
  MenuItemModel? getMenuItemByType(MenuType type) {
    try {
      return _menuItems.firstWhere((item) => item.type == type);
    } catch (e) {
      return null;
    }
  }

  /// 서브메뉴 찾기
  SubMenuModel? getSubMenuItem(MenuType parentType, int subMenuIndex) {
    final mainMenu = getMenuItemByType(parentType);
    if (mainMenu != null && subMenuIndex < mainMenu.subMenus.length) {
      return mainMenu.subMenus[subMenuIndex];
    }
    return null;
  }

  /// 제목으로 서브메뉴 찾기
  SubMenuModel? getSubMenuByTitle(String title) {
    for (final menuItem in _menuItems) {
      for (final subMenu in menuItem.subMenus) {
        if (subMenu.title == title) {
          return subMenu;
        }
      }
    }
    return null;
  }

  /// 대메뉴 선택
  void selectMainMenu(int index) {
    final menuItem = getMenuItemByIndex(index);
    if (menuItem != null) {
      MenuRouteHandler.handleMainMenuSelection(menuItem);
    }
  }

  /// 서브메뉴 선택 (SubMenuModel 객체로)
  void selectSubMenu(SubMenuModel subMenu) {
    MenuRouteHandler.selectSubMenu(subMenuModel: subMenu);
  }

  /// 서브메뉴 선택 (메뉴 타입과 인덱스로)
  void selectSubMenuByTypeAndIndex(MenuType parentType, int subMenuIndex) {
    MenuRouteHandler.selectSubMenu(menuType: parentType, subMenuIndex: subMenuIndex);
  }

  /// 서브메뉴 선택 (제목으로) - 가장 많이 사용되는 방식
  void selectSubMenuByTitle(String title) {
    MenuRouteHandler.selectSubMenu(title: title);
  }
}