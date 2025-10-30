import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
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
          [alt]="'Profile of ' + user.firstName + ' ' + user.lastName"
          class="profile-avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.firstName.charAt(0) }}{{ user.lastName.charAt(0) }}
        </div>
        <div class="profile-info">
          <h1>{{ user.firstName }} {{ user.lastName }}</h1>
          <p class="email">{{ user.email }}</p>
          <p class="location" *ngIf="user.location">{{ user.location }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="bio-section" *ngIf="user.bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="info-section">
          <h3>Profile Information</h3>
          <ul>
            <li><strong>Member since:</strong> {{ user.joinDate | date:'longDate' }}</li>
            <li *ngIf="user.id"><strong>User ID:</strong> {{ user.id }}</li>
          </ul>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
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
      font-size: 24px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .profile-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 5px 0;
    }
    
    .location {
      color: #888;
      font-style: italic;
      margin: 5px 0;
    }
    
    .profile-details h3 {
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
      margin-top: 20px;
    }
    
    .info-section ul {
      list-style: none;
      padding: 0;
    }
    
    .info-section li {
      padding: 5px 0;
      border-bottom: 1px solid #f5f5f5;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}