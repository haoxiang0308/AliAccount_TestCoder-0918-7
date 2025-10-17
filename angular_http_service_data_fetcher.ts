import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpErrorResponse } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * GET request
   */
  get<T>(url: string, options?: any): Observable<ApiResponse<T>> {
    return this.http.get<T>(url, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * POST request
   */
  post<T>(url: string, body: any, options?: any): Observable<ApiResponse<T>> {
    return this.http.post<T>(url, body, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * PUT request
   */
  put<T>(url: string, body: any, options?: any): Observable<ApiResponse<T>> {
    return this.http.put<T>(url, body, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * DELETE request
   */
  delete<T>(url: string, options?: any): Observable<ApiResponse<T>> {
    return this.http.delete<T>(url, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * Handle error
   */
  private handleError(error: HttpErrorResponse) {
    let errorMessage = 'An unknown error occurred';

    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }

    console.error(errorMessage);
    return throwError(() => errorMessage);
  }

  /**
   * Set base URL for API calls
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }

  /**
   * Get full URL with base URL if provided
   */
  private getFullUrl(url: string): string {
    return this.baseUrl ? `${this.baseUrl}/${url}` : url;
  }
}