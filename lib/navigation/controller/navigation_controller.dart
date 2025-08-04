import 'package:get/get.dart';
import '../models/menu_item_model.dart';
import '../services/navigation_service.dart';

class NavigationController extends GetxController {
  static NavigationController get to => Get.find();

  final NavigationService _navigationService = NavigationService();

  // 관찰 가능한 상태
  final RxList<MenuItemModel> menuItems = <MenuItemModel>[].obs;
  final RxList<bool> expandedStates = <bool>[].obs;
  final RxInt selectedMainMenuIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeNavigation();
  }

  /// 네비게이션 초기화
  void _initializeNavigation() {
    _navigationService.initialize();
    menuItems.value = _navigationService.getMenuItems();
    expandedStates.value = List.generate(menuItems.length, (index) => false);
  }

  /// 대메뉴 선택
  void selectMainMenu(int index) {
    selectedMainMenuIndex.value = index;
    _navigationService.selectMainMenu(index);
  }

  /// 서브메뉴 선택 (제목으로)
  void selectSubMenuByTitle(String title) {
    _navigationService.selectSubMenuByTitle(title);
  }

  /// 서브메뉴 선택 (타입과 인덱스로)
  void selectSubMenu(MenuType parentType, int subMenuIndex) {
    _navigationService.selectSubMenu(parentType, subMenuIndex);
  }

  /// 확장 상태 토글
  void toggleExpansion(int index) {
    if (index < expandedStates.length) {
      expandedStates[index] = !expandedStates[index];

      // 확장될 때 대메뉴도 선택
      if (expandedStates[index]) {
        selectMainMenu(index);
      }
    }
  }

  /// 확장 상태 설정
  void setExpansionState(int index, bool expanded) {
    if (index < expandedStates.length) {
      expandedStates[index] = expanded;
    }
  }

  /// 특정 메뉴 아이템 반환
  MenuItemModel? getMenuItemByIndex(int index) {
    return _navigationService.getMenuItemByIndex(index);
  }

  /// 현재 선택된 메뉴 정보
  MenuItemModel? get currentMainMenu {
    return getMenuItemByIndex(selectedMainMenuIndex.value);
  }

  /// 메뉴 상태 리셋
  void resetMenuState() {
    selectedMainMenuIndex.value = 0;
    expandedStates.fillRange(0, expandedStates.length, false);
  }
}