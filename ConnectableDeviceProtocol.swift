import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /// Intenta conectar al dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo es compatible con una característica específica
    /// - Parameter feature: La característica a verificar
    /// - Returns: `true` si el dispositivo soporta la característica, `false` en caso contrario
    func supports(feature: String) -> Bool
}

/// Extensión con implementación por defecto para algunas funcionalidades
extension ConnectableDevice {
    func supports(feature: String) -> Bool {
        // Por defecto, no se implementan características especiales
        return false
    }
}