import { Component, Input } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
  address?: {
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
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-container">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Name:</strong> {{ user.name }}
          </div>
          <div class="detail-item">
            <strong>Email:</strong> {{ user.email }}
          </div>
          <div class="detail-item">
            <strong>Phone:</strong> {{ user.phone }}
          </div>
          <div class="detail-item">
            <strong>Website:</strong> {{ user.website }}
          </div>
          
          <div *ngIf="user.address" class="address-section">
            <h4>Address</h4>
            <div class="detail-item">
              <strong>City:</strong> {{ user.address.city }}
            </div>
            <div class="detail-item">
              <strong>Street:</strong> {{ user.address.street }}
            </div>
            <div class="detail-item">
              <strong>Suite:</strong> {{ user.address.suite }}
            </div>
            <div class="detail-item">
              <strong>Zipcode:</strong> {{ user.address.zipcode }}
            </div>
            <div class="detail-item">
              <strong>Coordinates:</strong> {{ user.address.geo.lat }}, {{ user.address.geo.lng }}
            </div>
          </div>
          
          <div *ngIf="user.company" class="company-section">
            <h4>Company</h4>
            <div class="detail-item">
              <strong>Name:</strong> {{ user.company.name }}
            </div>
            <div class="detail-item">
              <strong>Catch Phrase:</strong> {{ user.company.catchPhrase }}
            </div>
            <div class="detail-item">
              <strong>BS:</strong> {{ user.company.bs }}
            </div>
          </div>
        </div>
      </div>
      
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      background-color: #f9f9f9;
    }
    
    .profile-container {
      background-color: white;
      padding: 20px;
      border-radius: 6px;
    }
    
    .profile-header h3 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      margin: 0 0 15px 0;
    }
    
    .profile-details {
      margin-top: 15px;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding-bottom: 8px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item strong {
      display: inline-block;
      width: 120px;
      color: #555;
    }
    
    .address-section, .company-section {
      margin-top: 20px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    h4 {
      margin: 0 0 10px 0;
      color: #444;
    }
    
    .no-user {
      text-align: center;
      color: #777;
      padding: 20px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | null = null;
}