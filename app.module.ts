import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { DateFormatterPipe } from './date-formatter.pipe';
import { ExampleComponent } from './example.component';

@NgModule({
  declarations: [
    ExampleComponent,
    DateFormatterPipe
  ],
  imports: [
    BrowserModule
  ],
  providers: [],
  bootstrap: [ExampleComponent]
})
export class AppModule { }