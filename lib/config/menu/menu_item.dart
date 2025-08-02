import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon,
  });

  
}

const appMenuItems = <MenuItem>[
    MenuItem(
      title: 'Counter Screen',
      subTitle: 'Pantalla contador',
      link: '/counter-screen',
      icon: Icons.add,
    ),

    MenuItem(
      title: 'Botones',
      subTitle: 'Varios botones en Flutter',
      link: '/buttons',
      icon: Icons.smart_button_outlined,
    ),

    MenuItem(
      title: 'Tarjetas',
      subTitle: 'Un contenedor estilizado',
      link: '/cards',
      icon: Icons.credit_card,
    ),

    MenuItem(
      title: 'ProgressIndicator',
      subTitle: 'Generales y controlados',
      link: '/progress',
      icon: Icons.refresh_rounded,
    ),

    MenuItem(
      title: 'Snackbars y dialogs',
      subTitle: 'Indicadores en pantalla',
      link: '/snackbars',
      icon: Icons.info_outline,
    ),

    MenuItem(
      title: 'Animated Containers',
      subTitle: 'Statefull widget animado',
      link: '/animated',
      icon: Icons.check_box_outline_blank_rounded,
    ),

    MenuItem(
      title: 'UI Controls + Tiles',
      subTitle: 'Una serie de controles en flutter',
      link: '/ui-controls',
      icon: Icons.car_rental_outlined,
    ),

    MenuItem(
      title: 'Introduccion a la aplicacion',
      subTitle: 'Pequeno tutorial introductorio',
      link: '/tutorial',
      icon: Icons.accessible_rounded,
    ),

    MenuItem(
      title: 'InfiniteScroll y Pull',
      subTitle: 'Listas infinitas y pull to refresh',
      link: '/infinite',
      icon: Icons.list_alt_rounded,
    ),

    MenuItem(
      title: 'Cambiar tema',
      subTitle: 'Cambiar tema de la aplicacion',
      link: '/theme-changer',
      icon: Icons.color_lens_outlined,
    ),

    
  ];