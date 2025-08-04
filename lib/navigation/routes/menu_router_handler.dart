import 'package:get/get.dart';
import 'package:m_wfm/modules/facility_board/controller/facility_board_controller.dart';
import '../models/menu_item_model.dart';

class MenuRouteHandler {
  static final FacilityBoardController _controller = Get.find<FacilityBoardController>();

  /// 대메뉴 선택 처리
  static void handleMainMenuSelection(MenuItemModel menuItem) {
    _controller.selectMenuIndex.value = menuItem.index;
    _resetSubMenuIndex(menuItem.type);
  }

  /// 서브메뉴 선택 처리 - 모든 방식을 지원하는 통합 메서드
  static void selectSubMenu({
    SubMenuModel? subMenuModel,
    String? title,
    MenuType? menuType,
    int? subMenuIndex,
  }) {
    MenuType? targetMenuType;
    int? targetSubMenuIndex;

    // 1. SubMenuModel 객체로 전달된 경우
    if (subMenuModel != null) {
      targetMenuType = subMenuModel.parentType;
      targetSubMenuIndex = subMenuModel.index;
    }
    // 2. 제목으로 전달된 경우 (기존 호환성)
    else if (title != null) {
      final menuInfo = _getMenuInfoByTitle(title);
      if (menuInfo != null) {
        targetMenuType = menuInfo.menuType;
        targetSubMenuIndex = menuInfo.subMenuIndex;
      }
    }
    // 3. 직접 타입과 인덱스로 전달된 경우
    else if (menuType != null && subMenuIndex != null) {
      targetMenuType = menuType;
      targetSubMenuIndex = subMenuIndex;
    }

    // 유효한 정보가 있으면 메뉴 선택 실행
    if (targetMenuType != null && targetSubMenuIndex != null) {
      final mainMenuIndex = _getMainMenuIndexByType(targetMenuType);
      _controller.selectMenuIndex.value = mainMenuIndex;
      _setSubMenuIndex(targetMenuType, targetSubMenuIndex);
    }
  }

  /// 기존 호환성을 위한 wrapper 메서드들
  static void handleSubMenuSelection(SubMenuModel subMenu) {
    selectSubMenu(subMenuModel: subMenu);
  }

  static void handleSubMenuByTitle(String subMenuTitle) {
    selectSubMenu(title: subMenuTitle);
  }

  /// 메뉴 타입별 서브메뉴 인덱스 초기화
  static void _resetSubMenuIndex(MenuType menuType) {
    switch (menuType) {
      case MenuType.maintenance:
        _controller.maintenanceSubMenuIndex.value = -1;
        break;
      case MenuType.reference:
      // 기준정보 서브메뉴 인덱스 (필요시 추가)
      // _controller.referenceSubMenuIndex.value = -1;
        break;
      case MenuType.drawingInfo:
        _controller.drawingQuerySubMenuIndex.value = -1;
        break;
    }
  }

  /// 메뉴 타입별 서브메뉴 인덱스 설정
  static void _setSubMenuIndex(MenuType menuType, int subMenuIndex) {
    switch (menuType) {
      case MenuType.maintenance:
        _controller.maintenanceSubMenuIndex.value = subMenuIndex;
        break;
      case MenuType.reference:
      // 기준정보 서브메뉴 인덱스 (필요시 추가)
      // _controller.referenceSubMenuIndex.value = subMenuIndex;
        break;
      case MenuType.drawingInfo:
        _controller.drawingQuerySubMenuIndex.value = subMenuIndex;
        break;
    }
  }

  /// 메뉴 타입으로 대메뉴 인덱스 반환
  static int _getMainMenuIndexByType(MenuType menuType) {
    switch (menuType) {
      case MenuType.maintenance:
        return 0;
      case MenuType.reference:
        return 1;
      case MenuType.drawingInfo:
        return 6;
    }
  }

  /// 제목으로 메뉴 정보 반환 (메뉴 타입과 서브메뉴 인덱스를 한번에)
  static _MenuInfo? _getMenuInfoByTitle(String title) {
    switch (title) {
    // 점검정비 서브메뉴들
      case '오늘의 작업':
        return _MenuInfo(MenuType.maintenance, 0);
      case '총괄작업 현황':
        return _MenuInfo(MenuType.maintenance, 1);
      case '작업자 현황':
        return _MenuInfo(MenuType.maintenance, 2);
      case '작업의뢰':
        return _MenuInfo(MenuType.maintenance, 3);
      case '공정률':
        return _MenuInfo(MenuType.maintenance, 4);

    // 기준정보 서브메뉴들
      case '기능위치•설비 조회/변경':
        return _MenuInfo(MenuType.reference, 0);
      case '기능위치/설비 생성':
        return _MenuInfo(MenuType.reference, 1);

    // 도면정보 서브메뉴들
      case '도면 조회':
        return _MenuInfo(MenuType.drawingInfo, 0);

      default:
        return null;
    }
  }
}

/// 메뉴 정보를 담는 내부 클래스
class _MenuInfo {
  final MenuType menuType;
  final int subMenuIndex;

  _MenuInfo(this.menuType, this.subMenuIndex);
}