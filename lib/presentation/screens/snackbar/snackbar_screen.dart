import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const name = 'snackbar_screen';
  const SnackbarScreen({super.key});

  void showCustomSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();

    final snakbar = SnackBar(
      content: const Text('Hola Mundo'),
      action: SnackBarAction(label: 'Ok!', onPressed: () {}),
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context).showSnackBar(snakbar);
  }

  void openDialog(BuildContext context) {

    showDialog(
      context: context,
      barrierDismissible: false,
       builder: (context) => AlertDialog(
          title: const Text('Estas seguro?'),
          content: const Text('Qui non do sit irure mollit ex et ipsum cillum nostrud. Aliquip consectetur dolor in aliqua nulla voluptate dolor. Eiusmod sunt aliqua ea cupidatat enim et consectetur voluptate tempor. Mollit do veniam enim anim commodo consectetur irure Lorem veniam. Laborum reprehenderit duis eu ea ipsum. Dolor enim ad nisi deserunt enim est id deserunt occaecat non ex commodo qui veniam. Incididunt irure eiusmod ex est magna ex excepteur.'),
          actions: [
            TextButton(onPressed: () => context.pop() , child: Text('Cancelar')),

            FilledButton(onPressed: () => context.pop() , child: Text('Aceptar')),
          ],
       ),
    );
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Snackbars y dialogos')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  children: [
                    const Text(
                      'Tempor qui consectetur exercitation dolore laborum anim amet fugiat reprehenderit ex aute in nulla. Tempor Lorem cillum et fugiat adipisicing. Adipisicing qui deserunt enim minim laborum ea eiusmod est excepteur officia ad. Consequat velit tempor officia aliqua officia. Tempor fugiat fugiat tempor cupidatat.',
                    ),
                  ],
                );
              },
              child: Text('Licencias usadas'),
            ),

            FilledButton.tonal(
              onPressed: () => openDialog(context),
              child: Text('Mostrar dialogos'),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        label: Text('Mostrar snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),
        onPressed: () => showCustomSnackbar(context),
      ),
    );
  }
}
