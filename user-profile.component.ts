import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  bio?: string;
  avatar?: string;
  joinDate?: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="'Avatar of ' + user.name"
          class="avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="profile-info">
          <h1>{{ user.name }}</h1>
          <p class="username">@{{ user.username }}</p>
          <p class="email">{{ user.email }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div *ngIf="user.bio" class="bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="info-grid">
          <div *ngIf="user.location" class="info-item">
            <strong>Location:</strong> {{ user.location }}
          </div>
          
          <div *ngIf="user.joinDate" class="info-item">
            <strong>Member since:</strong> {{ user.joinDate | date }}
          </div>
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
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .profile-info h1 {
      margin: 0 0 5px 0;
      font-size: 24px;
    }
    
    .username {
      color: #666;
      margin: 0 0 5px 0;
      font-style: italic;
    }
    
    .email {
      color: #007bff;
      margin: 0;
    }
    
    .bio h3 {
      margin-top: 0;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .info-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      gap: 10px;
    }
    
    .info-item {
      padding: 10px;
      background-color: #f8f9fa;
      border-radius: 4px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}