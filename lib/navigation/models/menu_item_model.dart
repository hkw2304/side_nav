class MenuItemModel {
  final int index;
  final String title;
  final String icon;
  final List<SubMenuModel> subMenus;
  final MenuType type;

  MenuItemModel({
    required this.index,
    required this.title,
    required this.icon,
    required this.subMenus,
    required this.type,
  });
}

class SubMenuModel {
  final int index;
  final String title;
  final MenuType parentType;

  SubMenuModel({
    required this.index,
    required this.title,
    required this.parentType,
  });
}

enum MenuType {
  maintenance,    // 점검정비 (index: 0)
  reference,      // 기준정보 (index: 1)
  drawingInfo,    // 도면정보 (index: 6)
}