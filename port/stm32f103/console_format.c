/* Board-only bounded formatter. Host builds continue using the original libc formatting. */
#include <stdarg.h>
#include <stddef.h>
#include <stdbool.h>

static void emit(char *dst, size_t cap, size_t *i, char c)
{ if (*i + 1 < cap) dst[*i] = c; ++*i; }
static void number(char *dst, size_t cap, size_t *i, unsigned long v)
{
    char reverse[16]; unsigned k = 0;
    do { reverse[k++] = (char)('0' + v % 10u); } while ((v /= 10u));
    while (k) emit(dst, cap, i, reverse[--k]);
}
int bb_snprintf(char *dst, size_t cap, const char *fmt, ...)
{
    size_t i=0; va_list args; va_start(args, fmt);
    while (*fmt) {
        if (*fmt != '%') { emit(dst, cap, &i, *fmt++); continue; }
        ++fmt;
        if (!*fmt) break;
        bool wide = *fmt == 'l';
        if (wide) { ++fmt; if (!*fmt) break; }
        switch (*fmt++) {
        case 's': { const char *s = va_arg(args,const char *); while (*s) emit(dst,cap,&i,*s++); break; }
        case 'd': { long n = wide ? va_arg(args,long) : (long)va_arg(args,int);
                    if (n<0) emit(dst,cap,&i,'-');
                    number(dst,cap,&i,n<0?0ul-(unsigned long)n:(unsigned long)n); break; }
        case 'u': number(dst,cap,&i,wide?va_arg(args,unsigned long):(unsigned long)va_arg(args,unsigned)); break;
        case '%': emit(dst,cap,&i,'%'); break;
        default: emit(dst,cap,&i,'?'); break;
        }
    }
    va_end(args); if(cap) dst[i<cap?i:cap-1] = '\0'; return (int)i;
}

/* The original CLI calls these only for base-10 command arguments. */
unsigned long bb_strtoul(const char *s, char **end, int base)
{
    const char *start=s;
    while (*s==' ' || *s=='\t') ++s;
    if (*s=='+') ++s;
    const char *digits=s; unsigned long v=0;
    if (base==10) while (*s>='0' && *s<='9') {
        unsigned d=(unsigned)(*s++-'0');
        if (v>(~0ul-d)/10ul) v=~0ul; else v=v*10ul+d;
    }
    if (end) *end=(char *)(s==digits?start:s);
    return v;
}
int bb_atoi(const char *s)
{
    while (*s==' ' || *s=='\t') ++s;
    bool neg=*s=='-'; if (neg) ++s;
    unsigned long u=bb_strtoul(s,0,10);
    if (u>2147483647ul) u=2147483647ul;
    return neg?-(int)u:(int)u;
}

char *bb_strtok(char *s,const char *sep)
{
    static char *rest;
    if (!s) s=rest;
    if (!s) return 0;
    for (;;) {
        const char *p=sep; while (*p && *p!=*s) ++p;
        if (!*p) break;
        ++s;
    }
    if (!*s) { rest=0; return 0; }
    char *start=s;
    for (;*s;++s) {
        const char *p=sep; while (*p && *p!=*s) ++p;
        if (*p) { *s++=0; break; }
    }
    rest=s; return start;
}
