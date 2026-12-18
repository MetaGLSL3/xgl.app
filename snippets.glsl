// Fonctions fournies (comme le mode geekest de twigl).
// Bruit simplex : webgl-noise, (C) 2011 Ashima Arts, Ian McEwan / Stefan Gustavson, licence MIT.
// https://github.com/ashima/webgl-noise
float mod289(float x){return x-floor(x*(1./289.))*289.;}
vec2 mod289(vec2 x){return x-floor(x*(1./289.))*289.;}
vec3 mod289(vec3 x){return x-floor(x*(1./289.))*289.;}
vec4 mod289(vec4 x){return x-floor(x*(1./289.))*289.;}
float permute(float x){return mod289((x*34.+1.)*x);}
vec3 permute(vec3 x){return mod289((x*34.+1.)*x);}
vec4 permute(vec4 x){return mod289((x*34.+1.)*x);}
float taylorInvSqrt(float r){return 1.79284291400159-.85373472095314*r;}
vec4 taylorInvSqrt(vec4 r){return 1.79284291400159-.85373472095314*r;}
float snoise2D(vec2 v){
 const vec4 C=vec4(.211324865405187,.366025403784439,-.577350269189626,.024390243902439);
 vec2 i=floor(v+dot(v,C.yy)),x0=v-i+dot(i,C.xx);
 vec2 i1=x0.x>x0.y?vec2(1,0):vec2(0,1);
 vec4 x12=x0.xyxy+C.xxzz;x12.xy-=i1;
 i=mod289(i);
 vec3 p=permute(permute(i.y+vec3(0,i1.y,1))+i.x+vec3(0,i1.x,1));
 vec3 m=max(.5-vec3(dot(x0,x0),dot(x12.xy,x12.xy),dot(x12.zw,x12.zw)),0.);
 m=m*m;m=m*m;
 vec3 x=2.*fract(p*C.www)-1.,h=abs(x)-.5,ox=floor(x+.5),a0=x-ox;
 m*=1.79284291400159-.85373472095314*(a0*a0+h*h);
 vec3 g;g.x=a0.x*x0.x+h.x*x0.y;g.yz=a0.yz*x12.xz+h.yz*x12.yw;
 return 130.*dot(m,g);
}
float snoise3D(vec3 v){
 const vec2 C=vec2(1./6.,1./3.);
 const vec4 D=vec4(0,.5,1,2);
 vec3 i=floor(v+dot(v,C.yyy)),x0=v-i+dot(i,C.xxx);
 vec3 g=step(x0.yzx,x0.xyz),l=1.-g,i1=min(g.xyz,l.zxy),i2=max(g.xyz,l.zxy);
 vec3 x1=x0-i1+C.xxx,x2=x0-i2+C.yyy,x3=x0-D.yyy;
 i=mod289(i);
 vec4 p=permute(permute(permute(i.z+vec4(0,i1.z,i2.z,1))+i.y+vec4(0,i1.y,i2.y,1))+i.x+vec4(0,i1.x,i2.x,1));
 vec3 ns=.142857142857*D.wyz-D.xzx;
 vec4 j=p-49.*floor(p*ns.z*ns.z),x_=floor(j*ns.z),y_=floor(j-7.*x_);
 vec4 x=x_*ns.x+ns.yyyy,y=y_*ns.x+ns.yyyy,h=1.-abs(x)-abs(y);
 vec4 b0=vec4(x.xy,y.xy),b1=vec4(x.zw,y.zw);
 vec4 s0=floor(b0)*2.+1.,s1=floor(b1)*2.+1.,sh=-step(h,vec4(0));
 vec4 a0=b0.xzyw+s0.xzyw*sh.xxyy,a1=b1.xzyw+s1.xzyw*sh.zzww;
 vec3 p0=vec3(a0.xy,h.x),p1=vec3(a0.zw,h.y),p2=vec3(a1.xy,h.z),p3=vec3(a1.zw,h.w);
 vec4 norm=taylorInvSqrt(vec4(dot(p0,p0),dot(p1,p1),dot(p2,p2),dot(p3,p3)));
 p0*=norm.x;p1*=norm.y;p2*=norm.z;p3*=norm.w;
 vec4 m=max(.6-vec4(dot(x0,x0),dot(x1,x1),dot(x2,x2),dot(x3,x3)),0.);
 m=m*m;
 return 42.*dot(m*m,vec4(dot(p0,x0),dot(p1,x1),dot(p2,x2),dot(p3,x3)));
}
vec4 grad4(float j,vec4 ip){
 const vec4 ones=vec4(1,1,1,-1);
 vec4 p,s;
 p.xyz=floor(fract(vec3(j)*ip.xyz)*7.)*ip.z-1.;
 p.w=1.5-dot(abs(p.xyz),ones.xyz);
 s=vec4(lessThan(p,vec4(0)));
 p.xyz=p.xyz+(s.xyz*2.-1.)*s.www;
 return p;
}
float snoise4D(vec4 v){
 const vec4 C=vec4(.138196601125011,.276393202250021,.414589803375032,-.447213595499958);
 vec4 i=floor(v+dot(v,vec4(.309016994374947451))),x0=v-i+dot(i,C.xxxx),i0;
 vec3 isX=step(x0.yzw,x0.xxx),isYZ=step(x0.zww,x0.yyz);
 i0.x=isX.x+isX.y+isX.z;i0.yzw=1.-isX;
 i0.y+=isYZ.x+isYZ.y;i0.zw+=1.-isYZ.xy;
 i0.z+=isYZ.z;i0.w+=1.-isYZ.z;
 vec4 i3=clamp(i0,0.,1.),i2=clamp(i0-1.,0.,1.),i1=clamp(i0-2.,0.,1.);
 vec4 x1=x0-i1+C.xxxx,x2=x0-i2+C.yyyy,x3=x0-i3+C.zzzz,x4=x0+C.wwww;
 i=mod289(i);
 float j0=permute(permute(permute(permute(i.w)+i.z)+i.y)+i.x);
 vec4 j1=permute(permute(permute(permute(i.w+vec4(i1.w,i2.w,i3.w,1))+i.z+vec4(i1.z,i2.z,i3.z,1))+i.y+vec4(i1.y,i2.y,i3.y,1))+i.x+vec4(i1.x,i2.x,i3.x,1));
 const vec4 ip=vec4(1./294.,1./49.,1./7.,0.);
 vec4 p0=grad4(j0,ip),p1=grad4(j1.x,ip),p2=grad4(j1.y,ip),p3=grad4(j1.z,ip),p4=grad4(j1.w,ip);
 vec4 norm=taylorInvSqrt(vec4(dot(p0,p0),dot(p1,p1),dot(p2,p2),dot(p3,p3)));
 p0*=norm.x;p1*=norm.y;p2*=norm.z;p3*=norm.w;p4*=taylorInvSqrt(dot(p4,p4));
 vec3 m0=max(.6-vec3(dot(x0,x0),dot(x1,x1),dot(x2,x2)),0.);
 vec2 m1=max(.6-vec2(dot(x3,x3),dot(x4,x4)),0.);
 m0=m0*m0;m1=m1*m1;
 return 49.*(dot(m0*m0,vec3(dot(p0,x0),dot(p1,x1),dot(p2,x2)))+dot(m1*m1,vec2(dot(p3,x3),dot(p4,x4))));
}
float fsnoise(vec2 c){return fract(sin(dot(c,vec2(12.9898,78.233)))*43758.5453);}
float fsnoiseDigits(vec2 c){return fract(sin(dot(c,vec2(.129898,.78233)))*437.585453);}
vec3 hsv(float h,float s,float v){vec4 t=vec4(1.,2./3.,1./3.,3.);vec3 p=abs(fract(vec3(h)+t.xyz)*6.-vec3(t.w));return v*mix(vec3(t.x),clamp(p-vec3(t.x),0.,1.),s);}
mat2 rotate2D(float r){float c=cos(r),s=sin(r);return mat2(c,s,-s,c);}
mat3 rotate3D(float a,vec3 x){vec3 n=normalize(x);float s=sin(a),c=cos(a),r=1.-c;return mat3(n.x*n.x*r+c,n.y*n.x*r+n.z*s,n.z*n.x*r-n.y*s,n.x*n.y*r-n.z*s,n.y*n.y*r+c,n.z*n.y*r+n.x*s,n.x*n.z*r+n.y*s,n.y*n.z*r-n.x*s,n.z*n.z*r+c);}
