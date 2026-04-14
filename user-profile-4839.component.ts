import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img [src]="user.avatarUrl" [alt]="user.name" class="avatar" />
        <h2>{{ user.name }}</h2>
        <p class="username">@{{ user.username }}</p>
      </div>
      <div class="profile-details">
        <div class="detail-item">
          <span class="label">Email:</span>
          <span class="value">{{ user.email }}</span>
        </div>
        <div class="detail-item">
          <span class="label">Location:</span>
          <span class="value">{{ user.location }}</span>
        </div>
        <div class="detail-item">
          <span class="label">Bio:</span>
          <span class="value">{{ user.bio }}</span>
        </div>
        <div class="stats">
          <div class="stat">
            <span class="stat-value">{{ user.followers }}</span>
            <span class="stat-label">Followers</span>
          </div>
          <div class="stat">
            <span class="stat-value">{{ user.following }}</span>
            <span class="stat-label">Following</span>
          </div>
          <div class="stat">
            <span class="stat-value">{{ user.repos }}</span>
            <span class="stat-label">Repositories</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #e1e4e8;
      border-radius: 8px;
      font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
    }
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      margin-bottom: 10px;
    }
    .profile-header h2 {
      margin: 0;
      color: #24292e;
    }
    .username {
      color: #6a737d;
      margin: 5px 0 0 0;
    }
    .detail-item {
      display: flex;
      justify-content: space-between;
      padding: 8px 0;
      border-bottom: 1px solid #eaecef;
    }
    .label {
      font-weight: 600;
      color: #24292e;
    }
    .value {
      color: #6a737d;
    }
    .stats {
      display: flex;
      justify-content: space-around;
      margin-top: 20px;
      padding-top: 20px;
      border-top: 2px solid #eaecef;
    }
    .stat {
      text-align: center;
    }
    .stat-value {
      display: block;
      font-size: 1.2em;
      font-weight: 600;
      color: #0366d6;
    }
    .stat-label {
      font-size: 0.85em;
      color: #6a737d;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: {
    name: string;
    username: string;
    avatarUrl: string;
    email: string;
    location: string;
    bio: string;
    followers: number;
    following: number;
    repos: number;
  };
}
