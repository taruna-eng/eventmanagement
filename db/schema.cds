namespace platform.events;

using { cuid } from '@sap/cds/common';

// ---------- Reusable Types ----------
type Email  : String(100);
type Phone  : String(15);
type Amount : Decimal(10,2);
type Rating : Integer;
type Name   : String(100);
type URL    : String(255);

// ---------- Enums ----------
type EventType : String enum {
  Conference; Workshop; Seminar; Webinar; Meetup;
};

type EventStatus : String enum {
  Draft; Published; Ongoing; Completed; Cancelled;
};

type TicketType : String enum {
  General; VIP; Student;
};

type RegistrationStatus : String enum {
  Confirmed; Cancelled; Waitlisted; Attended;
};

type VenueType : String enum {
  Auditorium; ConferenceHall; Outdoor; Virtual;
};

// ---------- Entities ----------

entity Venues : cuid {
  name           : Name;
  address        : String(200);
  city           : String(50);
  capacity       : Integer;
  type           : VenueType;
  amenities      : String(200);
  hourlyRate     : Amount;
  contactPerson  : Name;
  phone          : Phone;
  isActive       : Boolean default true;
}

entity Events : cuid {
  title            : String(100);
  description      : String(300);
  eventType        : EventType;
  venue            : Association to Venues;
  startDate        : Date;
  endDate          : Date;
  startTime        : Time;
  endTime          : Time;
  maxAttendees     : Integer;
  registeredCount  : Integer default 0;
  ticketPrice      : Amount;
  status           : EventStatus default 'Draft';
  organizerName    : Name;
  organizerEmail   : Email;
  tags             : String(200);
}

entity Speakers : cuid {
  name        : Name;
  email       : Email;
  phone       : Phone;
  bio         : String(500);
  company     : String(100);
  designation : String(100);
  expertise   : String(200);
  photoUrl    : URL;
  rating      : Rating;
  totalTalks  : Integer;
  isActive    : Boolean default true;
}

// ✅ Composite Key
entity EventSpeakers {
  key event   : Association to Events;
  key speaker : Association to Speakers;

  topic             : String(200);
  sessionTime       : Time;
  sessionDuration   : Integer;
  roomNumber        : String(20);
}

entity Registrations : cuid {
  event            : Association to Events;
  attendeeName     : Name;
  attendeeEmail    : Email;
  attendeePhone    : Phone;
  company          : String(100);
  ticketType       : TicketType;
  registrationDate : Date;
  status           : RegistrationStatus default 'Confirmed';
  amountPaid       : Amount;
  paymentId        : String(50);
}

entity Feedback : cuid {
  event            : Association to Events;
  attendeeEmail    : Email;
  overallRating    : Rating;
  contentRating    : Rating;
  venueRating      : Rating;
  speakerRating    : Rating;
  comment          : String(300);
  submittedAt      : DateTime;
}
