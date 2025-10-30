enum StatusPedido {
    case pendente
    case emProcessamento(detalhes: String)
    case enviado(codigoRastreio: String, dataEnvio: String)
    case entregue(dataEntrega: String, avaliacao: Int)
    case cancelado(motivo: String?)
}