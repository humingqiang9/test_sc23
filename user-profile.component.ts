import { Component, Input } from '@angular/core';

export interface UserProfile {
  id?: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="profile-avatar">
        <div class="default-avatar" *ngIf="!user.avatar">{{ getInitials(user.name) }}</div>
        <div class="profile-info">
          <h2 class="profile-name">{{ user.name }}</h2>
          <p class="profile-email">{{ user.email }}</p>
          <p class="profile-location" *ngIf="user.location">{{ user.location }}</p>
        </div>
      </div>
      <div class="profile-details">
        <div class="bio" *ngIf="user.bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        <div class="join-date" *ngIf="user.joinDate">
          <h3>Member since</h3>
          <p>{{ formatDate(user.joinDate) }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .profile-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .profile-email {
      margin: 0 0 5px 0;
      color: #666;
    }
    
    .profile-location {
      margin: 0;
      color: #888;
      font-style: italic;
    }
    
    .profile-details h3 {
      margin: 10px 0 5px 0;
      color: #555;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .profile-details p {
      margin: 5px 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    name: '',
    email: ''
  };

  getInitials(name: string): string {
    if (!name) return '';
    const names = name.split(' ');
    const initials = names.map(n => n.charAt(0)).join('');
    return initials.substring(0, 2).toUpperCase();
  }

  formatDate(date: Date): string {
    if (!date) return '';
    return new Date(date).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
  }
}