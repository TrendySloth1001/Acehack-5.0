export class HelloService {
  getGreeting() {
    return {
      success: true,
      message: "Hello World from Acehack! 🚀",
      timestamp: new Date().toISOString(),
    };
  }
}
