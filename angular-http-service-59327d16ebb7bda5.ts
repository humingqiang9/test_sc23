import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataHttpService {
  private baseUrl = '';

  private httpOptions = {
    headers: new HttpHeaders({
      'Content-Type': 'application/json'
    })
  };

  constructor(private http: HttpClient) {}

  /**
   * Configures the base URL for all API calls
   */
  configure(config: DataServiceConfig) {
    this.baseUrl = config.baseUrl || '';
  }

  /**
   * Makes a GET request to the specified endpoint
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = this.baseUrl + endpoint;
    return this.http.get<T>(url, this.httpOptions);
  }

  /**
   * Makes a POST request to the specified endpoint
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = this.baseUrl + endpoint;
    return this.http.post<T>(url, data, this.httpOptions);
  }

  /**
   * Makes a PUT request to the specified endpoint
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = this.baseUrl + endpoint;
    return this.http.put<T>(url, data, this.httpOptions);
  }

  /**
   * Makes a DELETE request to the specified endpoint
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = this.baseUrl + endpoint;
    return this.http.delete<T>(url, this.httpOptions);
  }

  /**
   * Makes a GET request with custom headers
   */
  getDataWithHeaders<T>(endpoint: string, headers: HttpHeaders): Observable<T> {
    const url = this.baseUrl + endpoint;
    return this.http.get<T>(url, { headers });
  }
}