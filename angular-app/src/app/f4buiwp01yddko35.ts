import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClientModule } from '@angular/common/http';

import { DataListComponent } from './data-list/data-list.component';
import { DataDetailComponent } from './data-detail/data-detail.component';
import { DataService } from './data.service';

@NgModule({
  declarations: [
    DataListComponent,
    DataDetailComponent
  ],
  imports: [
    CommonModule,
    HttpClientModule
  ],
  providers: [
    DataService
  ],
  exports: [
    DataListComponent,
    DataDetailComponent
  ]
})
export class DataManagementModule { }