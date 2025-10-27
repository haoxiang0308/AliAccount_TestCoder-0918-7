import { Component } from '@angular/core';
import { DateFormatterPipe } from './date-formatter.pipe';

@Component({
  selector: 'app-example',
  template: `
    <div>
      <h2>Date Formatting Examples</h2>
      <p>Today's date: {{ today | dateFormatter }}</p>
      <p>Short format: {{ today | dateFormatter:'short' }}</p>
      <p>Medium format: {{ today | dateFormatter:'medium' }}</p>
      <p>Long format: {{ today | dateFormatter:'long' }}</p>
      <p>Full format: {{ today | dateFormatter:'full' }}</p>
      <p>Time only: {{ today | dateFormatter:'time' }}</p>
      <p>Date and time: {{ today | dateFormatter:'datetime' }}</p>
      <p>ISO format: {{ today | dateFormatter:'iso' }}</p>
      <p>DD-MM-YYYY: {{ today | dateFormatter:'dd-mm-yyyy' }}</p>
      <p>MM-DD-YYYY: {{ today | dateFormatter:'mm-dd-yyyy' }}</p>
      <p>YYYY-MM-DD: {{ today | dateFormatter:'yyyy-mm-dd' }}</p>
    </div>
  `,
  standalone: true,
  imports: [DateFormatterPipe]
})
export class ExampleComponent {
  today: Date = new Date();
}