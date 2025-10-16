import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  // Add other properties as needed for your data model
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(`${this.baseUrl}/posts`);
  }

  getDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.baseUrl}/posts/${id}`);
  }

  postData(item: Partial<DataItem>): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataItem>(`${this.baseUrl}/posts`, item, { headers });
  }

  updateData(id: number, item: Partial<DataItem>): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataItem>(`${this.baseUrl}/posts/${id}`, item, { headers });
  }

  deleteData(id: number): Observable<any> {
    return this.http.delete(`${this.baseUrl}/posts/${id}`);
  }
}