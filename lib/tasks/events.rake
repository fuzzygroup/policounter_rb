namespace :events do 
  
  #rails g scaffold Organization name:string city:string state:string location:string organization_type:string
  
  # be rake events:init --trace
  task :init => :environment do
    Rake::Task["events:seed"].invoke
    Rake::Task["events:metrics"].invoke
  end
  
  # be rake user:seed --trace
  task :seed => :environment do
    
    event_structs = []
    event_structs << 
    OpenStruct.new(
      name: "4/5/2017 Protest",
      date_start: Date.new(2025,4,5),
      date_end: Date.new(2025,4,5),
      city: "Indianapolis",
      state: "IN",
      country: "US"
    )
    
    event_structs << 
    OpenStruct.new(
      name: "4/17/2017 Protest",
      date_start: Date.new(2025,4,17),
      date_end: Date.new(2025,4,17),
      city: "Indianapolis",
      state: "IN",
      country: "US"
    )
    
    add_events(event_structs)
  end
  
  def add_events(event_structs) 
    event_structs.each do |event_struct|
      puts "Processing event:\n   #{event_struct.name}"
      status, event = Event.find_or_create(event_struct)
    end
  end
  

  
  # be rake user:metrics
  task :metrics => :environment do
    klass = "Event"
    puts "For object: #{klass.to_s}, there are #{klass.constantize.count} objects in the database"
  end
  
end

