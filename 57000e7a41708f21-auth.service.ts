import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable, BehaviorSubject, throwError } from 'rxjs';
import { catchError, tap } from 'rxjs/operators';

export interface User {
  id: number;
  username: string;
  email: string;
  role: string;
}

export interface LoginCredentials {
  username: string;
  password: string;
}

export interface LoginResponse {
  token: string;
  user: User;
  expiresIn: number;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private baseUrl = '/api/auth';
  private currentUserSubject: BehaviorSubject<User | null>;
  public currentUser: Observable<User | null>;

  constructor(private http: HttpClient) {
    this.currentUserSubject = new BehaviorSubject<User | null>(this.getCurrentUserFromStorage());
    this.currentUser = this.currentUserSubject.asObservable();
  }

  private getCurrentUserFromStorage(): User | null {
    const stored = localStorage.getItem('currentUser');
    return stored ? JSON.parse(stored) : null;
  }

  login(credentials: LoginCredentials): Observable<LoginResponse> {
    return this.http.post<LoginResponse>(`${this.baseUrl}/login`, credentials).pipe(
      tap(response => {
        if (response.token && response.user) {
          this.storeUserSession(response);
        }
      }),
      catchError(error => {
        console.error('Login error:', error);
        return throwError(() => new Error('Credenciales inválidas'));
      })
    );
  }

  register(userData: Partial<User> & { password: string }): Observable<any> {
    return this.http.post(`${this.baseUrl}/register`, userData).pipe(
      tap(response => {
        if (response.token && response.user) {
          this.storeUserSession(response);
        }
      }),
      catchError(error => {
        console.error('Registration error:', error);
        return throwError(() => new Error('Error al registrar usuario'));
      })
    );
  }

  logout(): void {
    localStorage.removeItem('token');
    localStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  isAuthenticated(): boolean {
    return !!this.currentUserSubject.value;
  }

  hasRole(requiredRole: string): boolean {
    const user = this.currentUserSubject.value;
    return user ? user.role === requiredRole : false;
  }

  isAdmin(): boolean {
    return this.hasRole('admin');
  }

  isUser(): boolean {
    return this.hasRole('user');
  }

  refreshToken(): Observable<LoginResponse> {
    return this.http.post<LoginResponse>(`${this.baseUrl}/refresh-token`, {}).pipe(
      tap(response => {
        if (response.token && response.user) {
          this.storeUserSession(response);
        }
      })
    );
  }

  getUserProfile(): Observable<User> {
    return this.http.get<User>(`${this.baseUrl}/profile`).pipe(
      tap(user => {
        this.currentUserSubject.next(user);
      })
    );
  }

  updateUserProfile(profile: Partial<User>): Observable<User> {
    return this.http.put<User>(`${this.baseUrl}/profile`, profile).pipe(
      tap(user => {
        this.currentUserSubject.next(user);
      })
    );
  }

  private storeUserSession(response: LoginResponse): void {
    localStorage.setItem('token', response.token);
    localStorage.setItem('currentUser', JSON.stringify(response.user));
    this.currentUserSubject.next(response.user);
  }

  getToken(): string | null {
    return localStorage.getItem('token');
  }

  setHttpAuthHeaders(headers?: HttpHeaders): HttpHeaders {
    const token = this.getToken();
    if (!headers) {
      headers = new HttpHeaders();
    }
    
    if (token) {
      headers = headers.set('Authorization', `Bearer ${token}`);
    }
    
    return headers;
  }
}