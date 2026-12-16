import {createClient} from '@supabase/supabase-js';
export const db=()=>createClient(process.env.SUPABASE_URL,process.env.SUPABASE_SERVICE_ROLE_KEY,{auth:{persistSession:false}});
export const out=(data,statusCode=200)=>({statusCode,headers:{'Content-Type':'application/json','Cache-Control':'no-store'},body:JSON.stringify(data)});
export const fail=()=>out({error:'Unable to complete this request.'},500);
