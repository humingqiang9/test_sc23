// Definición de tipo para una respuesta de API
type ApiResponse = {
  data: any;
  status: number;
  message?: string;
  timestamp: string;
};

// Ejemplo de uso del tipo
const exampleResponse: ApiResponse = {
  data: { id: 1, name: "Ejemplo" },
  status: 200,
  message: "Operación exitosa",
  timestamp: new Date().toISOString(),
};