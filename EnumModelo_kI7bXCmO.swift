/**
 * Enum que representa o status de um pedido com informações adicionais
 */
enum StatusPedido {
    case recebido
    case emProcessamento(prioridade: Int)
    case enviado(destinatario: String, endereco: String)
    case entregue(data: String, assinatura: String?)
    case cancelado(motivo: String, data: String)
}

// Exemplo de uso do enum
let pedido1 = StatusPedido.recebido
let pedido2 = StatusPedido.emProcessamento(prioridade: 1)
let pedido3 = StatusPedido.enviado(destinatario: "João Silva", endereco: "Rua A, 123")
let pedido4 = StatusPedido.entregue(data: "2023-06-15", assinatura: "João Silva")
let pedido5 = StatusPedido.cancelado(motivo: "Cliente desistiu", data: "2023-06-10")