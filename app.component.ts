import { Component } from '@angular/core';
import { UserProfile } from './user-profile-12345.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="app">
      <h1>User Profile Examples</h1>
      
      <!-- Profile with avatar -->
      <app-user-profile [user]="user1"></app-user-profile>
      
      <!-- Profile without avatar (will show initials) -->
      <app-user-profile [user]="user2"></app-user-profile>
    </div>
  `,
  styles: [`
    .app {
      padding: 20px;
      background-color: #f5f5f5;
      min-height: 100vh;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
  `]
})
export class AppComponent {
  user1: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer with 5 years of experience in web technologies.',
    joinDate: '2020-05-15',
    location: 'San Francisco, CA'
  };
  
  user2: UserProfile = {
    id: 2,
    name: 'Jane Smith',
    email: 'jane.smith@example.com',
    bio: 'UI/UX designer passionate about creating beautiful user experiences.',
    joinDate: '2021-01-20',
    location: 'New York, NY'
  };
}