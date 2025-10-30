import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  description: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private data: DataItem[] = [
    { id: 1, name: 'Item 1', description: 'Description for item 1' },
    { id: 2, name: 'Item 2', description: 'Description for item 2' },
    { id: 3, name: 'Item 3', description: 'Description for item 3' }
  ];

  getData(): Observable<DataItem[]> {
    return of(this.data);
  }

  getItem(id: number): Observable<DataItem> {
    const item = this.data.find(i => i.id === id);
    return of(item!);
  }
}