import { Component, Input } from '@angular/core';
import { DataItem } from '../data.service';

@Component({
  selector: 'app-data-detail',
  template: `
    <div class="detail-container" *ngIf="dataItem">
      <h2>{{ dataItem.name }}</h2>
      <p><strong>ID:</strong> {{ dataItem.id }}</p>
      <p><strong>Description:</strong> {{ dataItem.description }}</p>
    </div>
    <div class="no-item" *ngIf="!dataItem">
      <p>No item selected</p>
    </div>
  `,
  styles: [`
    .detail-container {
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 4px;
      background-color: #f9f9f9;
    }
    .no-item {
      padding: 20px;
      color: #999;
      font-style: italic;
    }
    h2 {
      margin-top: 0;
      color: #333;
    }
  `]
})
export class DataDetailComponent {
  @Input() dataItem: DataItem | null = null;
}