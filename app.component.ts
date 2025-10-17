import { Component } from '@angular/core';
import { UserProfileComponent } from './user-profile.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="app">
      <h1>User Profile Example</h1>
      <app-user-profile [user]="sampleUser"></app-user-profile>
    </div>
  `,
  standalone: true,
  imports: [UserProfileComponent]
})
export class AppComponent {
  sampleUser: any = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    bio: 'Software developer passionate about web technologies.',
    joinDate: new Date('2022-01-15'),
    avatar: 'https://via.placeholder.com/80x80/007bff/ffffff?text=JD'
  };
}