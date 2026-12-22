// Section 4.1. usage: cyclic.exe out.txt   (then: python cyclic_match.py out.txt)
// All diagonally cyclic (Z_n, n odd) and bordered diagonally cyclic (Z_{n-1} + inf) Latin squares of order n,
// normalised; for each of the 3 conjugate 1-factorisations of K(n,n) test uniform + non-perfect; print those.
#include <cstdio>
#include <vector>
#include <algorithm>
#include <string>
using namespace std;
int n, m; int L[16][16]; long long cnt[2], outc[2]; FILE* fo;
static string ptype(const int* p, const int* q){ // cycles of p^{-1} q
  int inv[16]; for(int i=0;i<n;i++) inv[p[i]]=i; bool s[16]={0}; vector<int> t;
  for(int i=0;i<n;i++) if(!s[i]){int k=0,j=i; while(!s[j]){s[j]=1; j=inv[q[j]]; k++;} t.push_back(2*k);}
  sort(t.begin(),t.end()); string r; for(int x:t){ if(!r.empty()) r+='.'; r+=to_string(x);} return r; }
static void test(int kind){
  cnt[kind]++;
  int F[3][16][16];
  for(int r=0;r<n;r++) for(int c=0;c<n;c++){ int s=L[r][c]; F[0][r][c]=s; F[1][c][r]=s; F[2][s][r]=c; }
  for(int cj=0;cj<3;cj++){
    string t=ptype(F[cj][0],F[cj][1]); if(t==to_string(2*n)) continue; bool ok=true;
    for(int a=0;a<n&&ok;a++) for(int b=a+1;b<n;b++) if(ptype(F[cj][a],F[cj][b])!=t){ok=false;break;}
    if(!ok) continue; outc[kind]++;
    fprintf(fo,"#%lld |Aut| = 0\n%% n %d kind %s conj %d type %s\n",outc[kind],n,kind?"bordered":"cyclic",cj,t.c_str());
    for(int f=0;f<n;f++){ for(int v=0;v<n;v++) fprintf(fo,"%d %d ",v,n+F[cj][f][v]); fprintf(fo,"\n"); }
  } }
int sg[16]; bool usedv[16], usedd[16];
static void orth(int x){ // sigma(x), x=1..n-1, sigma(0)=0
  if(x==n){ for(int i=0;i<n;i++) for(int j=0;j<n;j++) L[i][j]=(i+sg[((j-i)%n+n)%n])%n; test(0); return; }
  for(int v=1;v<n;v++) if(!usedv[v]){ int d=((v-x)%n+n)%n; if(usedd[d]) continue; usedv[v]=usedd[d]=1; sg[x]=v; orth(x+1); usedv[v]=usedd[d]=0; } }
static void bord(int d){ // theta(d), d=1..m-1, values in 1..m-1, differences distinct; inf = index m
  if(d==m){ for(int i=0;i<m;i++){ for(int j=0;j<m;j++){ int e=((j-i)%m+m)%m; L[i][j]= e==0? m : (i+sg[e])%m; } L[i][m]=i; }
    int b=0; while(usedd[b]) b++; for(int j=0;j<m;j++) L[m][j]=(j+b)%m; L[m][m]=m; test(1); return; }
  for(int v=1;v<m;v++) if(!usedv[v]){ int df=((v-d)%m+m)%m; if(usedd[df]) continue; usedv[v]=usedd[df]=1; sg[d]=v; bord(d+1); usedv[v]=usedd[df]=0; } }
int main(int argc,char**argv){
  fo=fopen(argv[1],"w");
  for(n=4;n<=13;n++){ cnt[0]=cnt[1]=outc[0]=outc[1]=0;
    if(n&1){ fill(usedv,usedv+16,0); fill(usedd,usedd+16,0); sg[0]=0; usedv[0]=usedd[0]=1; orth(1); }
    m=n-1; fill(usedv,usedv+16,0); fill(usedd,usedd+16,0); bord(1);
    printf("n=%d cyclic squares %lld -> uniform non-perfect %lld; bordered squares %lld -> %lld\n",n,cnt[0],outc[0],cnt[1],outc[1]); fflush(stdout); }
  fclose(fo); }
