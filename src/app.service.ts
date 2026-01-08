import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  getHello(): string {
    return 'TssEST 123s - Hot reload test!';
  }
}
