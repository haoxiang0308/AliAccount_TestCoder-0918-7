import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class Db9f0693Service {
  private data = [
    { id: 1, name: 'Item 1' },
    { id: 2, name: 'Item 2' },
    { id: 3, name: 'Item 3' }
  ];

  constructor() { }

  getData(): any[] {
    return this.data;
  }

  addItem(item: any): void {
    this.data.push(item);
  }

  removeItem(id: number): void {
    this.data = this.data.filter(i => i.id !== id);
  }
}
