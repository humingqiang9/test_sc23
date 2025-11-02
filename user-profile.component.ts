import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ userProfile?.name || 'User Profile' }}</h2>
        <p class="username">@{{ userProfile?.username }}</p>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Name:</label>
          <span>{{ userProfile?.name }}</span>
        </div>
        
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ userProfile?.email }}</span>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ userProfile?.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Website:</label>
          <span>{{ userProfile?.website }}</span>
        </div>
        
        <div *ngIf="userProfile?.address" class="detail-item">
          <label>Address:</label>
          <div class="address">
            <p>{{ userProfile.address.street }}, {{ userProfile.address.suite }}</p>
            <p>{{ userProfile.address.city }}, {{ userProfile.address.zipcode }}</p>
          </div>
        </div>
        
        <div *ngIf="userProfile?.company" class="detail-item">
          <label>Company:</label>
          <span>{{ userProfile.company.name }}</span>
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
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header h2 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 20px 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 12px;
      padding-bottom: 12px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      color: #555;
    }
    
    .detail-item span, .address {
      flex: 1;
      color: #333;
    }
    
    .address p {
      margin: 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() userProfile: UserProfile | undefined;
}