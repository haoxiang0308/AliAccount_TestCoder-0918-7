import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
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
    <div class="user-profile-card">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="profile-avatar">
        <div class="default-avatar" *ngIf="!user.avatar">{{ user.name.charAt(0) }}</div>
        <h2 class="profile-name">{{ user.name }}</h2>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ user.email }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.location">
          <label>Location:</label>
          <span>{{ user.location }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.joinDate">
          <label>Member since:</label>
          <span>{{ user.joinDate | date:'longDate' }}</span>
        </div>
        
        <div class="detail-item bio" *ngIf="user.bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      max-width: 400px;
      margin: 20px auto;
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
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
      font-size: 32px;
      margin: 0 auto 10px;
    }
    
    .profile-name {
      margin: 0;
      color: #333;
    }
    
    .profile-details {
      text-align: left;
    }
    
    .detail-item {
      margin-bottom: 12px;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      display: inline-block;
      width: 100px;
    }
    
    .detail-item.bio label {
      vertical-align: top;
    }
    
    .detail-item p {
      display: inline-block;
      margin: 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    id: 0,
    name: '',
    email: ''
  };
}