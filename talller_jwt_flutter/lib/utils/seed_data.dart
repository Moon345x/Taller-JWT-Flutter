import '../models/universidad.dart';
import '../services/universidad_service.dart';

Future<void> seedUniversidades() async {
	final service = UniversidadService.instance;

	final universidades = [
		Universidad(
			id: '',
			nit: '890.399.010-6',
			nombre: 'UCEVA - Unidad Central del Valle del Cauca',
			direccion: 'Cra 27A #48-144, Tuluá - Valle del Cauca',
			telefono: '+57 602 2242202',
			paginaWeb: 'https://www.uceva.edu.co',
		),
		Universidad(
			id: '',
			nit: '890.399.439-1',
			nombre: 'Universidad del Valle',
			direccion: 'Calle 13 #100-00, Cali - Valle del Cauca',
			telefono: '+57 602 3212100',
			paginaWeb: 'https://www.univalle.edu.co',
		),
		Universidad(
			id: '',
			nit: '860.013.720-1',
			nombre: 'Pontificia Universidad Javeriana - Cali',
			direccion: 'Calle 18 #118-250, Cali - Valle del Cauca',
			telefono: '+57 602 3218200',
			paginaWeb: 'https://www.javerianacali.edu.co',
		),
	];

	for (final universidad in universidades) {
		try {
			await service.createUniversidad(universidad);
			print('✅ Universidad "${universidad.nombre}" creada');
		} catch (e) {
			print('❌ Error al crear ${universidad.nombre}: $e');
		}
	}

	print('🎉 Seed completado: ${universidades.length} universidades');
}
