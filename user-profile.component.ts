import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  company: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
  address: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <h2>{{ userProfile?.name }}'s Profile</h2>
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
          <div class="detail-item">
            <label>Company:</label>
            <span>{{ userProfile?.company.name }}</span>
          </div>
          <div class="detail-item">
            <label>Address:</label>
            <span>{{ userProfile?.address.street }}, {{ userProfile?.address.city }}</span>
          </div>
          <div class="detail-item">
            <label>Zipcode:</label>
            <span>{{ userProfile?.address.zipcode }}</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 20px;
      width: 100%;
      max-width: 500px;
    }
    
    .profile-card h2 {
      margin-top: 0;
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #f5f5f5;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 100px;
      color: #555;
    }
    
    .detail-item:last-child {
      border-bottom: none;
      margin-bottom: 0;
      padding-bottom: 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() userProfile: UserProfile | undefined;
}