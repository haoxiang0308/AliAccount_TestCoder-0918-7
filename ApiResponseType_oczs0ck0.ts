/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Código de estado HTTP
   */
  statusCode: number;
  
  /**
   * Mensaje descriptivo
   */
  message: string;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Posibles errores
   */
  errors?: string[];
  
  /**
   * Timestamp de la respuesta
   */
  timestamp: string;
};

export type { ApiResponse };