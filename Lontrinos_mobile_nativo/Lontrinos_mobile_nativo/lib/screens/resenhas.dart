import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/api_service.dart';
import '../ui/style/color.dart';
class ResenhasScreen extends StatefulWidget {
  const ResenhasScreen({super.key});
  @override
  State<ResenhasScreen> createState()=>_ResenhasScreenState();
}
class _ResenhasScreenState extends State<ResenhasScreen>{
  late Future<dynamic> dados;
  @override
  void initState(){super.initState();dados=ApiService.request('/resenhas/listar');}
  void atualizar(){setState(()=>dados=ApiService.request('/resenhas/listar'));}
  @override
  Widget build(BuildContext context)=>Scaffold(backgroundColor:AppColors.beige,appBar:AppBar(title:const Text('Resenhas')),body:FutureBuilder<dynamic>(future:dados,builder:(context,s){if(s.connectionState==ConnectionState.waiting)return const Center(child:CircularProgressIndicator());if(s.hasError)return Center(child:TextButton(onPressed:atualizar,child:const Text('Não foi possível carregar. Tentar novamente')));final lista=s.data is List?s.data as List:[];return RefreshIndicator(onRefresh:()async{atualizar();await dados;},child:ListView(padding:const EdgeInsets.all(16),children:[Text('Resenhas da comunidade',style:GoogleFonts.playfairDisplay(fontSize:26,color:AppColors.burgundy)),if(lista.isEmpty)const Padding(padding:EdgeInsets.all(24),child:Text('Nenhuma resenha publicada.')),for(final r in lista) Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text((r['livro']?['titulo']??'Livro').toString(),style:GoogleFonts.playfairDisplay(fontSize:20,fontWeight:FontWeight.bold)),Text((r['usuario']?['apelido']??r['usuario']?['nome']??'Leitor').toString()),Text('★ ${((r['nota'] as num? ?? 0)/2).toStringAsFixed(1)} / 5'),Text((r['titulo']??'').toString(),style:const TextStyle(fontWeight:FontWeight.bold)),if(r['spoiler']==true)ExpansionTile(title:const Text('Contém spoiler'),children:[Text((r['texto']??'').toString())])else Text((r['texto']??'').toString())])))]));}));
}
