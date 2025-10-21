import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  bio?: string;
  avatar?: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          alt="{{user.name}}'s avatar" 
          class="avatar"
          (error)="handleImageError($event)"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="user-info">
          <h1>{{ user.name }}</h1>
          <p class="username">@{{ user.username }}</p>
          <p class="email">{{ user.email }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item" *ngIf="user.bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="detail-item">
          <label>Member since:</label>
          <p>{{ user.joinDate | date:'longDate' }}</p>
        </div>
        
        <div class="detail-item">
          <label>Status:</label>
          <span [class]="'status ' + (user.isActive ? 'active' : 'inactive')">
            {{ user.isActive ? 'Active' : 'Inactive' }}
          </span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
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
      font-weight: bold;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 5px 0;
    }
    
    .email {
      color: #007bff;
      margin: 0;
    }
    
    .profile-details {
      margin-top: 20px;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      display: block;
      margin-bottom: 5px;
    }
    
    .detail-item p {
      margin: 0;
      color: #333;
    }
    
    .status {
      padding: 4px 8px;
      border-radius: 4px;
      font-size: 0.9em;
    }
    
    .active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
  
  handleImageError(event: any) {
    event.target.src = 'assets/default-avatar.png'; // fallback image
  }
}