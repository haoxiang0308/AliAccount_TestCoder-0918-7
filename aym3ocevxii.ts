import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  // Add more properties as needed for your data structure
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  // GET request
  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(`${this.baseUrl}/posts`);
  }

  // GET request with ID
  getDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.baseUrl}/posts/${id}`);
  }

  // POST request
  postData(data: any): Observable<any> {
    const headers = new HttpHeaders({ 'Content-Type': 'application/json' });
    return this.http.post(`${this.baseUrl}/posts`, data, { headers });
  }

  // PUT request
  updateData(id: number, data: any): Observable<any> {
    const headers = new HttpHeaders({ 'Content-Type': 'application/json' });
    return this.http.put(`${this.baseUrl}/posts/${id}`, data, { headers });
  }

  // DELETE request
  deleteData(id: number): Observable<any> {
    return this.http.delete(`${this.baseUrl}/posts/${id}`);
  }
}