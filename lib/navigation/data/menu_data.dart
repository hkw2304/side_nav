import '../models/menu_item_model.dart';

class MenuData {
  static List<MenuItemModel> getMenuItems() {
    return [
      // 점검정비 (index: 0)
      MenuItemModel(
        index: 0,
        title: '점검정비',
        icon: 'assets/icons/facility/ic_facility_menu_1.svg',
        type: MenuType.maintenance,
        subMenus: [
          SubMenuModel(
            index: 0,
            title: '오늘의 작업',
            parentType: MenuType.maintenance,
          ),
          SubMenuModel(
            index: 1,
            title: '총괄작업 현황',
            parentType: MenuType.maintenance,
          ),
          SubMenuModel(
            index: 2,
            title: '작업자 현황',
            parentType: MenuType.maintenance,
          ),
          SubMenuModel(
            index: 3,
            title: '작업의뢰',
            parentType: MenuType.maintenance,
          ),
          SubMenuModel(
            index: 4,
            title: '공정률',
            parentType: MenuType.maintenance,
          ),
        ],
      ),

      // 기준정보 (index: 1)
      MenuItemModel(
        index: 1,
        title: '기준정보',
        icon: 'assets/icons/facility/ic_facility_menu_2.svg',
        type: MenuType.reference,
        subMenus: [
          SubMenuModel(
            index: 0,
            title: '기능위치•설비 조회/변경',
            parentType: MenuType.reference,
          ),
          SubMenuModel(
            index: 1,
            title: '기능위치/설비 생성',
            parentType: MenuType.reference,
          ),
        ],
      ),

      // 도면정보 (index: 6)
      MenuItemModel(
        index: 6,
        title: '도면정보',
        icon: 'assets/icons/facility/ic_facility_menu_7.svg',
        type: MenuType.drawingInfo,
        subMenus: [
          SubMenuModel(
            index: 0,
            title: '도면 조회',
            parentType: MenuType.drawingInfo,
          ),
        ],
      ),
    ];
  }
}