namespace :estimate_types do 
  
  #rails g scaffold Organization name:string city:string state:string location:string organization_type:string
  
  # be rake estimate_types:init --trace
  task :init => :environment do
    Rake::Task["estimate_types:seed"].invoke
    Rake::Task["estimate_types:metrics"].invoke
  end
  
  # be rake user:seed --trace
  task :seed => :environment do
    
    estimate_type_structs = []
    estimate_type_structs << 
    OpenStruct.new(
      name: "eyeball",
    )
    
    estimate_type_structs << 
    OpenStruct.new(
      name: "clicker_counter",
    )

    estimate_type_structs << 
    OpenStruct.new(
      name: "drone",
    )

    
    add_estimate_types(estimate_type_structs)
  end
  
  def add_estimate_types(estimate_type_structs) 
    estimate_type_structs.each do |estimate_type_struct|
      puts "Processing event:\n   #{estimate_type_struct.name}"
      status, estimate_type = EstimateType.find_or_create(estimate_type_struct)
    end
  end
  

  
  # be rake user:metrics
  task :metrics => :environment do
    klass = "EstimateType"
    puts "For object: #{klass.to_s}, there are #{klass.constantize.count} objects in the database"
  end
  
end

