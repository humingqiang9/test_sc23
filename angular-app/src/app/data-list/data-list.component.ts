import { Component, OnInit } from '@angular/core';
import { DataService, DataItem } from '../data.service';

@Component({
  selector: 'app-data-list',
  template: `
    <div class="container">
      <h2>Data List</h2>
      <ul class="data-list">
        <li *ngFor="let item of dataItems" class="data-item">
          <h3>{{ item.name }}</h3>
          <p>{{ item.description }}</p>
        </li>
      </ul>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
    }
    .data-list {
      list-style: none;
      padding: 0;
    }
    .data-item {
      border: 1px solid #ccc;
      margin: 10px 0;
      padding: 15px;
      border-radius: 4px;
    }
    h3 {
      margin: 0 0 10px 0;
      color: #333;
    }
    p {
      margin: 0;
      color: #666;
    }
  `]
})
export class DataListComponent implements OnInit {
  dataItems: DataItem[] = [];

  constructor(private dataService: DataService) { }

  ngOnInit(): void {
    this.dataService.getData().subscribe(data => {
      this.dataItems = data;
    });
  }
}