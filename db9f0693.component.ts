import { Component, OnInit } from '@angular/core';
import { Db9f0693Service } from './db9f0693.service';

@Component({
  selector: 'app-db9f0693',
  templateUrl: './db9f0693.component.html',
  styleUrls: ['./db9f0693.component.css']
})
export class Db9f0693Component implements OnInit {
  title = 'Componente Angular db9f0693';
  data: any[] = [];

  constructor(private db9f0693Service: Db9f0693Service) { }

  ngOnInit(): void {
    this.data = this.db9f0693Service.getData();
  }
}
