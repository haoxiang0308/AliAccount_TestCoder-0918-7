import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  // GET request
  getData<T>(endpoint: string): Observable<T> {
    return this.http.get<T>(`${this.baseUrl}/${endpoint}`);
  }

  // POST request
  postData<T>(endpoint: string, data: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.post<T>(`${this.baseUrl}/${endpoint}`, data, { headers });
  }

  // PUT request
  updateData<T>(endpoint: string, data: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.put<T>(`${this.baseUrl}/${endpoint}`, data, { headers });
  }

  // DELETE request
  deleteData<T>(endpoint: string): Observable<T> {
    return this.http.delete<T>(`${this.baseUrl}/${endpoint}`);
  }

  // Custom request with options
  customRequest<T>(method: string, endpoint: string, body?: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    switch (method.toUpperCase()) {
      case 'GET':
        return this.http.get<T>(`${this.baseUrl}/${endpoint}`, { headers });
      case 'POST':
        return this.http.post<T>(`${this.baseUrl}/${endpoint}`, body, { headers });
      case 'PUT':
        return this.http.put<T>(`${this.baseUrl}/${endpoint}`, body, { headers });
      case 'DELETE':
        return this.http.delete<T>(`${this.baseUrl}/${endpoint}`, { headers });
      default:
        throw new Error(`Unsupported method: ${method}`);
    }
  }
}