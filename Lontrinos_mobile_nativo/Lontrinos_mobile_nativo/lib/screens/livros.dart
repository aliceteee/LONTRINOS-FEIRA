import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import '../services/api_service.dart';
import '../ui/style/color.dart';

class LivrosScreen extends StatefulWidget {
  const LivrosScreen({super.key});
  @override
  State<LivrosScreen> createState() => _LivrosScreenState();
}
class _LivrosScreenState extends State<LivrosScreen> {
  final busca = TextEditingController();
  List<Map<String,dynamic>> livros = [];
  bool carregando = true;
  String erro = '';
  @override
  void initState() { super.initState(); pesquisar(); }
  @override
  void dispose() { busca.dispose(); super.dispose(); }
  Future<void> pesquisar() async {
    setState(() { carregando = true; erro = ''; });
    try {
      final r = await http.get(Uri.https('openlibrary.org','/search.json', {'q': busca.text.trim().isEmpty ? 'subject:fiction language:por' : busca.text.trim(), 'lang':'pt','limit':'24','fields':'key,title,author_name,cover_i,first_publish_year'}));
      if(r.statusCode != 200) throw Exception('Não foi possível buscar livros');
      final docs = jsonDecode(r.body)['docs'] as List;
      if(mounted) setState(() { livros = docs.map((x) => Map<String,dynamic>.from(x)).toList(); });
    } catch(e) { if(mounted) setState(() => erro = 'Não foi possível carregar os livros.'); }
    finally { if(mounted) setState(() => carregando = false); }
  }
  String autor(Map l) => (l['author_name'] as List?)?.join(', ') ?? 'Autor desconhecido';
  String capa(Map l) => l['cover_i'] == null ? '' : 'https://covers.openlibrary.org/b/id/${l['cover_i']}-M.jpg';
  Future<void> detalhes(Map<String,dynamic> l) async {
    String descricao = 'Sinopse indisponível.';
    try { final r = await http.get(Uri.parse('https://openlibrary.org${l['key']}.json')); final d = jsonDecode(r.body)['description']; if(d is String) descricao = d; if(d is Map) descricao = d['value']?.toString() ?? descricao; } catch (_) {}
    if(!mounted) return;
    showModalBottomSheet(context: context,isScrollControlled:true,builder:(ctx)=>SafeArea(child: SingleChildScrollView(padding:const EdgeInsets.all(24),child:Column(mainAxisSize:MainAxisSize.min,children:[Text(l['title'].toString(),style:GoogleFonts.playfairDisplay(fontSize:25,fontWeight:FontWeight.bold)),Text(autor(l)),const SizedBox(height:16),Text(descricao),const SizedBox(height:16),for(final status in ['lidos','lendo','quero']) OutlinedButton(onPressed:() async {try {final lista = List<dynamic>.from(ApiService.usuario['estante'] is List ? ApiService.usuario['estante'] : []); lista.removeWhere((x)=>x is Map && x['id']==l['key']); lista.add({'id':l['key'],'titulo':l['title'],'autor':autor(l),'capa':capa(l),'status':status,'favorito':false}); final u=await ApiService.request('/leitores/perfil',method:'PUT',body:{'estante':lista}); if(u is Map) ApiService.usuario.addAll(Map<String,dynamic>.from(u)); ApiService.usuario['estante']=lista; if(ctx.mounted) Navigator.pop(ctx); } catch(e){if(ctx.mounted) ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content:Text(e.toString())));}},child:Text({'lidos':'Já li','lendo':'Estou lendo','quero':'Quero ler'}[status]!))]))));
  }
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor:AppColors.beige,appBar:AppBar(title:const Text('Biblioteca')),body:Padding(padding:const EdgeInsets.all(16),child:Column(children:[Text('Sua próxima história',style:GoogleFonts.playfairDisplay(fontSize:27,color:AppColors.burgundy)),const SizedBox(height:12),TextField(controller:busca,onSubmitted:(_)=>pesquisar(),decoration:InputDecoration(hintText:'Buscar livros ou autores',suffixIcon:IconButton(onPressed:pesquisar,icon:const Icon(Icons.search)))),const SizedBox(height:16),Expanded(child:carregando?const Center(child:CircularProgressIndicator()):erro.isNotEmpty?Center(child:Text(erro)):GridView.builder(gridDelegate:const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent:200,mainAxisExtent:285,crossAxisSpacing:12,mainAxisSpacing:12),itemCount:livros.length,itemBuilder:(context,i){final l=livros[i];return Card(child:InkWell(onTap:()=>detalhes(l),child:Padding(padding:const EdgeInsets.all(10),child:Column(children:[Expanded(child:capa(l).isEmpty?const Icon(Icons.menu_book,size:60):Image.network(capa(l),fit:BoxFit.contain,errorBuilder:(_,__,___)=>const Icon(Icons.menu_book,size:60))),Text(l['title'].toString(),maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.bold)),Text(autor(l),maxLines:1,overflow:TextOverflow.ellipsis),const Text('Ver mais')]))));}))])));
}
