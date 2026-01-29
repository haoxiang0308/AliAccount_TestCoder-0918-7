import { Component, OnInit } from '@angular/core';

interface UserProfile {
  name: string;
  email: string;
  avatarUrl: string;
  bio: string;
  location: string;
  website: string;
  joinDate: Date;
  followers: number;
  following: number;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatarUrl; else avatarPlaceholder" 
          [src]="user.avatarUrl" 
          [alt]="user.name"
          class="avatar"
        >
        <ng-template #avatarPlaceholder>
          <div class="avatar-placeholder">
            {{ user.name.charAt(0) | uppercase }}
          </div>
        </ng-template>
        <h1>{{ user.name }}</h1>
        <p class="email">{{ user.email }}</p>
      </div>

      <div class="profile-stats">
        <div class="stat">
          <span class="stat-value">{{ user.followers }}</span>
          <span class="stat-label">Followers</span>
        </div>
        <div class="stat">
          <span class="stat-value">{{ user.following }}</span>
          <span class="stat-label">Following</span>
        </div>
      </div>

      <div class="profile-info">
        <div class="info-section">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>

        <div class="info-section">
          <h3>Location</h3>
          <p>{{ user.location }}</p>
        </div>

        <div class="info-section">
          <h3>Website</h3>
          <a [href]="user.website" target="_blank">{{ user.website }}</a>
        </div>

        <div class="info-section">
          <h3>Member Since</h3>
          <p>{{ user.joinDate | date:'longDate' }}</p>
        </div>
      </div>

      <div class="profile-actions">
        <button class="btn-primary">Follow</button>
        <button class="btn-secondary">Message</button>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 0 auto;
      padding: 20px;
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }

    .profile-header {
      text-align: center;
      padding-bottom: 20px;
      border-bottom: 1px solid #e0e0e0;
    }

    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }

    .avatar-placeholder {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      background: #6c5ce7;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 48px;
      margin-bottom: 15px;
    }

    h1 {
      margin: 0;
      font-size: 28px;
      color: #333;
    }

    .email {
      color: #666;
      margin: 5px 0 0;
    }

    .profile-stats {
      display: flex;
      justify-content: center;
      gap: 40px;
      padding: 20px 0;
    }

    .stat {
      text-align: center;
    }

    .stat-value {
      display: block;
      font-size: 24px;
      font-weight: bold;
      color: #6c5ce7;
    }

    .stat-label {
      color: #999;
      font-size: 14px;
    }

    .profile-info {
      margin-top: 20px;
    }

    .info-section {
      margin-bottom: 20px;
    }

    .info-section h3 {
      font-size: 16px;
      color: #333;
      margin-bottom: 8px;
    }

    .info-section p, .info-section a {
      color: #666;
      font-size: 15px;
      line-height: 1.5;
    }

    .info-section a {
      color: #6c5ce7;
      text-decoration: none;
    }

    .info-section a:hover {
      text-decoration: underline;
    }

    .profile-actions {
      display: flex;
      gap: 10px;
      padding-top: 20px;
      border-top: 1px solid #e0e0e0;
    }

    .btn-primary, .btn-secondary {
      flex: 1;
      padding: 12px 20px;
      border: none;
      border-radius: 6px;
      font-size: 15px;
      cursor: pointer;
      transition: background-color 0.2s;
    }

    .btn-primary {
      background: #6c5ce7;
      color: white;
    }

    .btn-primary:hover {
      background: #5b4bc4;
    }

    .btn-secondary {
      background: #f0f0f0;
      color: #333;
    }

    .btn-secondary:hover {
      background: #e0e0e0;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatarUrl: '',
    bio: 'Software developer passionate about building great products. Love coding, coffee, and hiking.',
    location: 'San Francisco, CA',
    website: 'https://johndoe.dev',
    joinDate: new Date('2023-01-15'),
    followers: 1250,
    following: 342
  };

  constructor() {}

  ngOnInit(): void {
    // Initialization logic can be added here
  }
}
