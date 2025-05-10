# Scaffold Commands

rails g scaffold Organization name:string city:string state:string location:string organization_type:string

rails g scaffold Group name:string organization:references active:boolean

rails g scaffold VettingQuestion body:text organization:references user:references group:references active:boolean

rails g scaffold VettingTranscript name:string  organization:references user:references group:references chat_type:string chat_user:string active:boolean body:text extracted_objects:jsonb 


rails g scaffold Event name:string date_start:date date_end:date city:string state:string country:string

rails g scaffold EstimateType name:string

rails g scaffold Estimate event:references estimate_type:references user:references metric:integer estimate_at:datetime confidence:float ip_address:string user_agent:string 