import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Db9f0693Component } from './db9f0693.component';
import { Db9f0693Service } from './db9f0693.service';

@NgModule({
  declarations: [
    Db9f0693Component
  ],
  imports: [
    CommonModule,
    FormsModule
  ],
  providers: [
    Db9f0693Service
  ],
  exports: [
    Db9f0693Component
  ]
})
export class Db9f0693Module { }
