sealed class NewsDetailEvent {
  // Permite crear eventos de detalle constantes
  const NewsDetailEvent();
}

class NewsDetailRequested extends NewsDetailEvent {
  // Pide cargar el articulo correspondiente al id
  const NewsDetailRequested(this.id);

  final String id;
}
