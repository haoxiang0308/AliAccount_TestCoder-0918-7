import { Component, Input } from '@angular/core';
import { CommonModule } from '@angular/common';

export interface UserProfile {
  name: string;
  email: string;
  avatar: string;
  role: string;
  bio?: string;
}

@Component({
  selector: 'app-user-profile',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img [src]="profile.avatar" [alt]="'Avatar of ' + profile.name" class="avatar" />
        <div class="profile-info">
          <h2>{{ profile.name }}</h2>
          <p class="role">{{ profile.role }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ profile.email }}</span>
        </div>
        
        <div class="detail-item" *ngIf="profile.bio">
          <label>Bio:</label>
          <span>{{ profile.bio }}</span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      gap: 15px;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
    }
    
    .profile-info h2 {
      margin: 0 0 5px 0;
      font-size: 20px;
      color: #333;
    }
    
    .role {
      margin: 0;
      color: #666;
      font-size: 14px;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
      gap: 15px;
    }
    
    .detail-item {
      display: flex;
      justify-content: space-between;
      padding: 10px 0;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
    }
    
    .detail-item span {
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() profile!: UserProfile;
}