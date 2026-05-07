import 'package:flutter/material.dart';
import 'package:ludoboardgames/ui/components/app_logo.dart';

class LudoTopAppBar extends StatelessWidget implements PreferredSizeWidget { // Para implementar a AppBar corretamente com o tamanho
 
  final List<Widget>? actions; // Lista de widgets de ações que podem ter na AppBar (como ícone de configurações, lupa de pesquisa, etc...)
 
  const LudoTopAppBar({super.key, this.actions}); // Precisamos declarar a lista no construtor

  @override
  Widget build(BuildContext context) {
    return AppBar( //Já é um componente pronto do Flutter para criarmos uma AppBar
      backgroundColor: Theme.of(context).colorScheme.background, // Tema vigente do SO
      elevation: 1,
      title: const AppLogo(),
      actions: actions, // Serão todas as ações que a AppBar irá receber
    );
  }
  
  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); // Como implementamos uma interface, precisamos implementar o método
}