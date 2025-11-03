// Definición del tipo para una respuesta de API
type ApiResponse<T = any> = {
  data: T;
  status: number;
  message?: string;
  timestamp: string;
  success: boolean;
};

export type { ApiResponse };