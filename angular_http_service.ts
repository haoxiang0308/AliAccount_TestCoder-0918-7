import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  // Define the structure of your API response here
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  // GET request
  getData(endpoint: string): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<ApiResponse>(url);
  }

  // POST request
  postData(endpoint: string, data: any): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<ApiResponse>(url, data, { headers });
  }

  // PUT request
  updateData(endpoint: string, data: any): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<ApiResponse>(url, data, { headers });
  }

  // DELETE request
  deleteData(endpoint: string): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<ApiResponse>(url);
  }

  // Custom method with options
  getDataWithOptions(endpoint: string, options?: any): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<ApiResponse>(url, options);
  }
}