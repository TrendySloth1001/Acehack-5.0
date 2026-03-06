import { Request, Response } from "express";
import { HelloService } from "./hello.service";

export class HelloController {
  private helloService: HelloService;

  constructor() {
    this.helloService = new HelloService();
  }

  getHello = (_req: Request, res: Response) => {
    const result = this.helloService.getGreeting();
    res.json(result);
  };
}
