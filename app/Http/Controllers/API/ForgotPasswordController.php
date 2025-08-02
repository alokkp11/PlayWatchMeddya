<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Password; 
use Illuminate\Support\Str;
use Carbon\Carbon;
use DB;
use Mail;

class ForgotPasswordController extends Controller
{
    /**
    * Write code on Method
    *
    * @return response()
    */
    public function forget()
    {
       $credintials = request()->validate(['email'=> 'required|email']);
       Password::sendResetLink($credintials);
       return response()->json([
        'message'=> 'Reset Password Link send on your Link id'
    ]);
    }


    /**
    * Write code on Method
    *
    * @return response()
    */
      public function showForgetPasswordForm()
      {
         return view('auth.forgetPassword');
      }
  
    /**
     * Write code on Method
     *
     * @return response()
     */
      public function submitForgetPasswordForm(Request $request)
      {

        
          $request->validate([
              'email' => 'required|email|exists:users',
          ]);
  
          $token = Str::random(64);
      
         $data = \DB::table('password_resets')->insert([
              'email' => $request->email, 
              'token' => $token, 
              'created_at' => Carbon::now()
            ]);

            // $ur =  Request::url();
            $ur = $request->all();
            // dd($ur);
            $url = $ur.$token;
           
            // $url = 'http://127.0.0.1:8000/api/reset-password/'.$token;
              
          Mail::send('email', ['token' => $token, 'url'=>$url], function($message) use($request){
              $message->to($request->email);
              $message->subject('Reset Password');
              
          });
  
          return response()->json([
            'message'=> 'We have e-mailed your password reset link!'
        ]);
      }
      /**
       * Write code on Method
       *
       * @return response()
       */
    public function showResetPasswordForm($token) {

        $user_email = DB::table('password_resets')->first();

        return view('forgetPasswordLink', ['token' => $token,]);
    }
  
    /**
     * Write code on Method
     *
     * @return response()
     */
    public function submitResetPasswordForm(Request $request)
    {
        $request->validate([
            'email' => 'required|email|exists:users',
            'password' => 'required|string|min:6|confirmed',
            'password_confirmation' => 'required'
        ]);
  
        $updatePassword = DB::table('password_resets')->where(['email' => $request->email, 'token' => $request->token])->first();
  
        if(!$updatePassword){
            return back()->withInput()->with('error', 'Invalid token!');
        }
  
        $user = User::where('email', $request->email)->update(['password' => Hash::make($request->password)]);
 
        DB::table('password_resets')->where(['email'=> $request->email])->delete();
  
        return redirect('/login')->with('message', 'Your password has been changed!');
      }
}
