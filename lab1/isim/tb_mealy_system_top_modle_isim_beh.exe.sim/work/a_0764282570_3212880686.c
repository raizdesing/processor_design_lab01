/**********************************************************************/
/*   ____  ____                                                       */
/*  /   /\/   /                                                       */
/* /___/  \  /                                                        */
/* \   \   \/                                                       */
/*  \   \        Copyright (c) 2003-2009 Xilinx, Inc.                */
/*  /   /          All Right Reserved.                                 */
/* /---/   /\                                                         */
/* \   \  /  \                                                      */
/*  \___\/\___\                                                    */
/***********************************************************************/

/* This file is designed for use with ISim build 0x7708f090 */

#define XSI_HIDE_SYMBOL_SPEC true
#include "xsi.h"
#include <memory.h>
#ifdef __GNUC__
#include <stdlib.h>
#else
#include <malloc.h>
#define alloca _alloca
#endif
static const char *ng0 = "I:/Raiz/Desktop/Processor_Pre_Lab/lrp/lab1/tb_mealy_system_top_modle.vhd";
extern char *STD_STANDARD;
extern char *IEEE_P_2592010699;

unsigned char ieee_p_2592010699_sub_1744673427_503743352(char *, char *, unsigned int , unsigned int );


unsigned char work_a_0764282570_3212880686_sub_352678364_3057020925(char *t1, char *t2, char *t3)
{
    char t5[24];
    unsigned char t0;
    char *t6;
    unsigned char t7;
    char *t8;
    char *t9;
    int t10;
    char *t11;
    int t12;
    char *t13;
    int t14;
    int t15;
    int t16;
    int t17;
    int t18;
    unsigned char t19;
    char *t20;
    int t21;
    char *t22;
    int t23;
    int t24;
    unsigned int t25;
    unsigned int t26;
    unsigned int t27;
    char *t28;
    unsigned char t29;
    unsigned char t30;
    char *t31;
    int t32;
    char *t33;
    int t34;
    int t35;
    unsigned int t36;
    unsigned int t37;
    unsigned int t38;
    char *t39;
    unsigned char t40;
    unsigned char t41;

LAB0:    t6 = (t5 + 4U);
    t7 = (t2 != 0);
    if (t7 == 1)
        goto LAB3;

LAB2:    t8 = (t5 + 12U);
    *((char **)t8) = t3;
    t9 = (t3 + 8U);
    t10 = *((int *)t9);
    t11 = (t3 + 4U);
    t12 = *((int *)t11);
    t13 = (t3 + 0U);
    t14 = *((int *)t13);
    t15 = t14;
    t16 = t12;

LAB4:    t17 = (t16 * t10);
    t18 = (t15 * t10);
    if (t18 <= t17)
        goto LAB5;

LAB7:    t0 = (unsigned char)1;

LAB1:    return t0;
LAB3:    *((char **)t6) = t2;
    goto LAB2;

LAB5:    t20 = (t3 + 0U);
    t21 = *((int *)t20);
    t22 = (t3 + 8U);
    t23 = *((int *)t22);
    t24 = (t15 - t21);
    t25 = (t24 * t23);
    t26 = (1U * t25);
    t27 = (0 + t26);
    t28 = (t2 + t27);
    t29 = *((unsigned char *)t28);
    t30 = (t29 != (unsigned char)2);
    if (t30 == 1)
        goto LAB11;

LAB12:    t19 = (unsigned char)0;

LAB13:    if (t19 != 0)
        goto LAB8;

LAB10:
LAB9:
LAB6:    if (t15 == t16)
        goto LAB7;

LAB15:    t12 = (t15 + t10);
    t15 = t12;
    goto LAB4;

LAB8:    t0 = (unsigned char)0;
    goto LAB1;

LAB11:    t31 = (t3 + 0U);
    t32 = *((int *)t31);
    t33 = (t3 + 8U);
    t34 = *((int *)t33);
    t35 = (t15 - t32);
    t36 = (t35 * t34);
    t37 = (1U * t36);
    t38 = (0 + t37);
    t39 = (t2 + t38);
    t40 = *((unsigned char *)t39);
    t41 = (t40 != (unsigned char)3);
    t19 = t41;
    goto LAB13;

LAB14:    goto LAB9;

LAB16:;
}

static void work_a_0764282570_3212880686_p_0(char *t0)
{
    char *t1;
    char *t2;
    char *t3;
    unsigned char t4;
    unsigned char t5;
    char *t6;
    char *t7;
    char *t8;
    char *t9;
    int64 t10;
    int64 t11;

LAB0:    t1 = (t0 + 6152U);
    t2 = *((char **)t1);
    if (t2 == 0)
        goto LAB2;

LAB3:    goto *t2;

LAB2:    xsi_set_current_line(64, ng0);

LAB4:    t2 = (t0 + 1512U);
    t3 = *((char **)t2);
    t4 = *((unsigned char *)t3);
    t5 = (!(t4));
    if (t5 != 0)
        goto LAB5;

LAB7:    xsi_set_current_line(70, ng0);
    t2 = (t0 + 6784);
    t3 = (t2 + 56U);
    t6 = *((char **)t3);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(71, ng0);

LAB18:    *((char **)t1) = &&LAB19;

LAB1:    return;
LAB5:    xsi_set_current_line(65, ng0);
    t2 = (t0 + 6784);
    t6 = (t2 + 56U);
    t7 = *((char **)t6);
    t8 = (t7 + 56U);
    t9 = *((char **)t8);
    *((unsigned char *)t9) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(66, ng0);
    t2 = (t0 + 5048U);
    t3 = *((char **)t2);
    t10 = *((int64 *)t3);
    t11 = (t10 / 2);
    t2 = (t0 + 5960);
    xsi_process_wait(t2, t11);

LAB10:    *((char **)t1) = &&LAB11;
    goto LAB1;

LAB6:;
LAB8:    xsi_set_current_line(67, ng0);
    t2 = (t0 + 6784);
    t3 = (t2 + 56U);
    t6 = *((char **)t3);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)3;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(68, ng0);
    t2 = (t0 + 5048U);
    t3 = *((char **)t2);
    t10 = *((int64 *)t3);
    t11 = (t10 / 2);
    t2 = (t0 + 5960);
    xsi_process_wait(t2, t11);

LAB14:    *((char **)t1) = &&LAB15;
    goto LAB1;

LAB9:    goto LAB8;

LAB11:    goto LAB9;

LAB12:    goto LAB4;

LAB13:    goto LAB12;

LAB15:    goto LAB13;

LAB16:    goto LAB2;

LAB17:    goto LAB16;

LAB19:    goto LAB17;

}

void work_a_0764282570_3212880686_sub_3271358481_54575813(char *t0, char *t1, char *t2, char *t3)
{
    char t5[24];
    char t24[16];
    char t26[16];
    char *t6;
    unsigned char t7;
    char *t8;
    char *t9;
    char *t10;
    char *t11;
    unsigned int t12;
    char *t13;
    char *t14;
    char *t15;
    unsigned int t16;
    unsigned char t17;
    unsigned int t18;
    char *t19;
    char *t20;
    char *t21;
    char *t23;
    char *t25;
    char *t27;
    char *t28;
    int t29;
    unsigned int t30;
    unsigned int t31;
    unsigned char t32;

LAB0:    t6 = (t5 + 4U);
    t7 = (t2 != 0);
    if (t7 == 1)
        goto LAB3;

LAB2:    t8 = (t5 + 12U);
    *((char **)t8) = t3;
    t9 = (t0 + 2312U);
    t10 = *((char **)t9);
    t9 = (t0 + 11880U);
    t11 = (t9 + 12U);
    t12 = *((unsigned int *)t11);
    t12 = (t12 * 1U);
    t13 = (t0 + 2472U);
    t14 = *((char **)t13);
    t13 = (t0 + 11880U);
    t15 = (t13 + 12U);
    t16 = *((unsigned int *)t15);
    t16 = (t16 * 1U);
    t17 = 1;
    if (t12 == t16)
        goto LAB6;

LAB7:    t17 = 0;

LAB8:    if (t17 == 0)
        goto LAB4;

LAB5:    t9 = (t0 + 2632U);
    t10 = *((char **)t9);
    t7 = *((unsigned char *)t10);
    t9 = (t0 + 3272U);
    t11 = *((char **)t9);
    t17 = *((unsigned char *)t11);
    t32 = (t7 == t17);
    if (t32 == 0)
        goto LAB12;

LAB13:    t9 = (t0 + 2792U);
    t10 = *((char **)t9);
    t7 = *((unsigned char *)t10);
    t9 = (t0 + 3432U);
    t11 = *((char **)t9);
    t17 = *((unsigned char *)t11);
    t32 = (t7 == t17);
    if (t32 == 0)
        goto LAB14;

LAB15:    t9 = (t0 + 2952U);
    t10 = *((char **)t9);
    t7 = *((unsigned char *)t10);
    t9 = (t0 + 3592U);
    t11 = *((char **)t9);
    t17 = *((unsigned char *)t11);
    t32 = (t7 == t17);
    if (t32 == 0)
        goto LAB16;

LAB17:    t9 = (t0 + 3112U);
    t10 = *((char **)t9);
    t7 = *((unsigned char *)t10);
    t9 = (t0 + 3752U);
    t11 = *((char **)t9);
    t17 = *((unsigned char *)t11);
    t32 = (t7 == t17);
    if (t32 == 0)
        goto LAB18;

LAB19:
LAB1:    return;
LAB3:    *((char **)t6) = t2;
    goto LAB2;

LAB4:    t21 = (t0 + 12040);
    t25 = ((STD_STANDARD) + 1008);
    t27 = (t26 + 0U);
    t28 = (t27 + 0U);
    *((int *)t28) = 1;
    t28 = (t27 + 4U);
    *((int *)t28) = 13;
    t28 = (t27 + 8U);
    *((int *)t28) = 1;
    t29 = (13 - 1);
    t30 = (t29 * 1);
    t30 = (t30 + 1);
    t28 = (t27 + 12U);
    *((unsigned int *)t28) = t30;
    t23 = xsi_base_array_concat(t23, t24, t25, (char)97, t21, t26, (char)97, t2, t3, (char)101);
    t28 = (t3 + 12U);
    t30 = *((unsigned int *)t28);
    t30 = (t30 * 1U);
    t31 = (13U + t30);
    xsi_report(t23, t31, (unsigned char)3);
    goto LAB5;

LAB6:    t18 = 0;

LAB9:    if (t18 < t12)
        goto LAB10;
    else
        goto LAB8;

LAB10:    t19 = (t10 + t18);
    t20 = (t14 + t18);
    if (*((unsigned char *)t19) != *((unsigned char *)t20))
        goto LAB7;

LAB11:    t18 = (t18 + 1);
    goto LAB9;

LAB12:    t9 = (t0 + 12053);
    t15 = ((STD_STANDARD) + 1008);
    t19 = (t26 + 0U);
    t20 = (t19 + 0U);
    *((int *)t20) = 1;
    t20 = (t19 + 4U);
    *((int *)t20) = 18;
    t20 = (t19 + 8U);
    *((int *)t20) = 1;
    t29 = (18 - 1);
    t12 = (t29 * 1);
    t12 = (t12 + 1);
    t20 = (t19 + 12U);
    *((unsigned int *)t20) = t12;
    t14 = xsi_base_array_concat(t14, t24, t15, (char)97, t9, t26, (char)97, t2, t3, (char)101);
    t20 = (t3 + 12U);
    t12 = *((unsigned int *)t20);
    t12 = (t12 * 1U);
    t16 = (18U + t12);
    xsi_report(t14, t16, (unsigned char)3);
    goto LAB13;

LAB14:    t9 = (t0 + 12071);
    t15 = ((STD_STANDARD) + 1008);
    t19 = (t26 + 0U);
    t20 = (t19 + 0U);
    *((int *)t20) = 1;
    t20 = (t19 + 4U);
    *((int *)t20) = 18;
    t20 = (t19 + 8U);
    *((int *)t20) = 1;
    t29 = (18 - 1);
    t12 = (t29 * 1);
    t12 = (t12 + 1);
    t20 = (t19 + 12U);
    *((unsigned int *)t20) = t12;
    t14 = xsi_base_array_concat(t14, t24, t15, (char)97, t9, t26, (char)97, t2, t3, (char)101);
    t20 = (t3 + 12U);
    t12 = *((unsigned int *)t20);
    t12 = (t12 * 1U);
    t16 = (18U + t12);
    xsi_report(t14, t16, (unsigned char)3);
    goto LAB15;

LAB16:    t9 = (t0 + 12089);
    t15 = ((STD_STANDARD) + 1008);
    t19 = (t26 + 0U);
    t20 = (t19 + 0U);
    *((int *)t20) = 1;
    t20 = (t19 + 4U);
    *((int *)t20) = 19;
    t20 = (t19 + 8U);
    *((int *)t20) = 1;
    t29 = (19 - 1);
    t12 = (t29 * 1);
    t12 = (t12 + 1);
    t20 = (t19 + 12U);
    *((unsigned int *)t20) = t12;
    t14 = xsi_base_array_concat(t14, t24, t15, (char)97, t9, t26, (char)97, t2, t3, (char)101);
    t20 = (t3 + 12U);
    t12 = *((unsigned int *)t20);
    t12 = (t12 * 1U);
    t16 = (19U + t12);
    xsi_report(t14, t16, (unsigned char)3);
    goto LAB17;

LAB18:    t9 = (t0 + 12108);
    t15 = ((STD_STANDARD) + 1008);
    t19 = (t26 + 0U);
    t20 = (t19 + 0U);
    *((int *)t20) = 1;
    t20 = (t19 + 4U);
    *((int *)t20) = 17;
    t20 = (t19 + 8U);
    *((int *)t20) = 1;
    t29 = (17 - 1);
    t12 = (t29 * 1);
    t12 = (t12 + 1);
    t20 = (t19 + 12U);
    *((unsigned int *)t20) = t12;
    t14 = xsi_base_array_concat(t14, t24, t15, (char)97, t9, t26, (char)97, t2, t3, (char)101);
    t20 = (t3 + 12U);
    t12 = *((unsigned int *)t20);
    t12 = (t12 * 1U);
    t16 = (17U + t12);
    xsi_report(t14, t16, (unsigned char)3);
    goto LAB19;

}

void work_a_0764282570_3212880686_sub_1275814570_54575813(char *t0, char *t1, unsigned char t2, char *t3, unsigned char t4, char *t5, char *t6, char *t7)
{
    char t9[56];
    char t10[16];
    char t15[16];
    char *t11;
    char *t12;
    int t13;
    unsigned int t14;
    char *t16;
    int t17;
    char *t18;
    unsigned char t19;
    char *t20;
    char *t21;
    char *t22;
    unsigned char t23;
    char *t24;
    char *t25;
    unsigned char t26;
    char *t27;
    char *t28;
    char *t29;
    char *t30;
    char *t31;
    char *t32;
    int64 t33;
    char *t34;
    char *t35;
    char *t36;
    char *t37;
    char *t38;

LAB0:    t11 = (t10 + 0U);
    t12 = (t11 + 0U);
    *((int *)t12) = 1;
    t12 = (t11 + 4U);
    *((int *)t12) = 0;
    t12 = (t11 + 8U);
    *((int *)t12) = -1;
    t13 = (0 - 1);
    t14 = (t13 * -1);
    t14 = (t14 + 1);
    t12 = (t11 + 12U);
    *((unsigned int *)t12) = t14;
    t12 = (t15 + 0U);
    t16 = (t12 + 0U);
    *((int *)t16) = 3;
    t16 = (t12 + 4U);
    *((int *)t16) = 0;
    t16 = (t12 + 8U);
    *((int *)t16) = -1;
    t17 = (0 - 3);
    t14 = (t17 * -1);
    t14 = (t14 + 1);
    t16 = (t12 + 12U);
    *((unsigned int *)t16) = t14;
    t16 = (t9 + 4U);
    *((unsigned char *)t16) = t2;
    t18 = (t9 + 5U);
    t19 = (t3 != 0);
    if (t19 == 1)
        goto LAB3;

LAB2:    t20 = (t9 + 13U);
    *((char **)t20) = t10;
    t21 = (t9 + 21U);
    *((unsigned char *)t21) = t4;
    t22 = (t9 + 22U);
    t23 = (t5 != 0);
    if (t23 == 1)
        goto LAB5;

LAB4:    t24 = (t9 + 30U);
    *((char **)t24) = t15;
    t25 = (t9 + 38U);
    t26 = (t6 != 0);
    if (t26 == 1)
        goto LAB7;

LAB6:    t27 = (t9 + 46U);
    *((char **)t27) = t7;
    t28 = (t0 + 6976);
    t29 = (t28 + 56U);
    t30 = *((char **)t29);
    t31 = (t30 + 56U);
    t32 = *((char **)t31);
    *((unsigned char *)t32) = t2;
    xsi_driver_first_trans_fast(t28);
    t11 = (t0 + 7040);
    t12 = (t11 + 56U);
    t28 = *((char **)t12);
    t29 = (t28 + 56U);
    t30 = *((char **)t29);
    t31 = (t0 + 11896U);
    t32 = (t31 + 12U);
    t14 = *((unsigned int *)t32);
    t14 = (t14 * 1U);
    memcpy(t30, t3, t14);
    xsi_driver_first_trans_fast(t11);
    t11 = (t0 + 7104);
    t12 = (t11 + 56U);
    t28 = *((char **)t12);
    t29 = (t28 + 56U);
    t30 = *((char **)t29);
    *((unsigned char *)t30) = t4;
    xsi_driver_first_trans_delta(t11, 0U, 1, 0LL);
    t11 = (t0 + 7168);
    t12 = (t11 + 56U);
    t28 = *((char **)t12);
    t29 = (t28 + 56U);
    t30 = *((char **)t29);
    t31 = (t0 + 11928U);
    t32 = (t31 + 12U);
    t14 = *((unsigned int *)t32);
    t14 = (t14 * 1U);
    memcpy(t30, t5, t14);
    xsi_driver_first_trans_fast(t11);
    t33 = (1 * 1000LL);
    xsi_process_wait(t1, t33);

LAB11:    t11 = (t1 + 88U);
    t12 = *((char **)t11);
    t28 = (t12 + 2480U);
    *((unsigned int *)t28) = 1U;
    t29 = (t1 + 88U);
    t30 = *((char **)t29);
    t31 = (t30 + 0U);
    getcontext(t31);
    t32 = (t1 + 88U);
    t34 = *((char **)t32);
    t35 = (t34 + 2480U);
    t14 = *((unsigned int *)t35);
    if (t14 == 1)
        goto LAB12;

LAB13:    t36 = (t1 + 88U);
    t37 = *((char **)t36);
    t38 = (t37 + 2480U);
    *((unsigned int *)t38) = 3U;

LAB9:
LAB10:
LAB8:    t11 = (t7 + 12U);
    t14 = *((unsigned int *)t11);
    t14 = (t14 * 1U);
    t12 = (char *)alloca(t14);
    memcpy(t12, t6, t14);
    work_a_0764282570_3212880686_sub_3271358481_54575813(t0, t1, t12, t7);

LAB1:    return;
LAB3:    *((char **)t18) = t3;
    goto LAB2;

LAB5:    *((char **)t22) = t5;
    goto LAB4;

LAB7:    *((char **)t25) = t6;
    goto LAB6;

LAB12:    xsi_saveStackAndSuspend(t1);
    goto LAB13;

}

void work_a_0764282570_3212880686_sub_2722596283_54575813(char *t0, char *t1, unsigned char t2, char *t3, unsigned char t4, char *t5, char *t6, char *t7)
{
    char t9[56];
    char t10[16];
    char t15[16];
    char *t11;
    char *t12;
    int t13;
    unsigned int t14;
    char *t16;
    int t17;
    char *t18;
    unsigned char t19;
    char *t20;
    char *t21;
    char *t22;
    unsigned char t23;
    char *t24;
    char *t25;
    unsigned char t26;
    char *t27;
    char *t28;
    char *t29;
    char *t30;
    unsigned int t31;
    char *t32;
    char *t33;
    unsigned int t34;
    char *t35;
    char *t36;
    char *t37;
    char *t38;
    char *t39;
    char *t40;
    char *t41;
    char *t42;
    char *t43;
    char *t44;
    char *t45;
    int64 t46;

LAB0:    t11 = (t10 + 0U);
    t12 = (t11 + 0U);
    *((int *)t12) = 1;
    t12 = (t11 + 4U);
    *((int *)t12) = 0;
    t12 = (t11 + 8U);
    *((int *)t12) = -1;
    t13 = (0 - 1);
    t14 = (t13 * -1);
    t14 = (t14 + 1);
    t12 = (t11 + 12U);
    *((unsigned int *)t12) = t14;
    t12 = (t15 + 0U);
    t16 = (t12 + 0U);
    *((int *)t16) = 3;
    t16 = (t12 + 4U);
    *((int *)t16) = 0;
    t16 = (t12 + 8U);
    *((int *)t16) = -1;
    t17 = (0 - 3);
    t14 = (t17 * -1);
    t14 = (t14 + 1);
    t16 = (t12 + 12U);
    *((unsigned int *)t16) = t14;
    t16 = (t9 + 4U);
    *((unsigned char *)t16) = t2;
    t18 = (t9 + 5U);
    t19 = (t3 != 0);
    if (t19 == 1)
        goto LAB3;

LAB2:    t20 = (t9 + 13U);
    *((char **)t20) = t10;
    t21 = (t9 + 21U);
    *((unsigned char *)t21) = t4;
    t22 = (t9 + 22U);
    t23 = (t5 != 0);
    if (t23 == 1)
        goto LAB5;

LAB4:    t24 = (t9 + 30U);
    *((char **)t24) = t15;
    t25 = (t9 + 38U);
    t26 = (t6 != 0);
    if (t26 == 1)
        goto LAB7;

LAB6:    t27 = (t9 + 46U);
    *((char **)t27) = t7;
    t28 = (t10 + 12U);
    t14 = *((unsigned int *)t28);
    t14 = (t14 * 1U);
    t29 = (char *)alloca(t14);
    memcpy(t29, t3, t14);
    t30 = (t15 + 12U);
    t31 = *((unsigned int *)t30);
    t31 = (t31 * 1U);
    t32 = (char *)alloca(t31);
    memcpy(t32, t5, t31);
    t33 = (t7 + 12U);
    t34 = *((unsigned int *)t33);
    t34 = (t34 * 1U);
    t35 = (char *)alloca(t34);
    memcpy(t35, t6, t34);
    work_a_0764282570_3212880686_sub_1275814570_54575813(t0, t1, t2, t29, t4, t32, t35, t7);
    t11 = (t0 + 992U);
    xsi_add_dynamic_wait(t1, t11, -1, -1);

LAB11:    t12 = (t1 + 224U);
    t12 = *((char **)t12);
    xsi_wp_set_status(t12, 1);
    t28 = (t1 + 88U);
    t30 = *((char **)t28);
    t33 = (t30 + 2480U);
    *((unsigned int *)t33) = 1U;
    t36 = (t1 + 88U);
    t37 = *((char **)t36);
    t38 = (t37 + 0U);
    getcontext(t38);
    t39 = (t1 + 88U);
    t40 = *((char **)t39);
    t41 = (t40 + 2480U);
    t14 = *((unsigned int *)t41);
    if (t14 == 1)
        goto LAB12;

LAB13:    t42 = (t1 + 88U);
    t43 = *((char **)t42);
    t44 = (t43 + 2480U);
    *((unsigned int *)t44) = 3U;

LAB9:
LAB10:    t45 = (t0 + 992U);
    t19 = ieee_p_2592010699_sub_1744673427_503743352(IEEE_P_2592010699, t45, 0U, 0U);
    if (t19 == 1)
        goto LAB8;
    else
        goto LAB11;

LAB3:    *((char **)t18) = t3;
    goto LAB2;

LAB5:    *((char **)t22) = t5;
    goto LAB4;

LAB7:    *((char **)t25) = t6;
    goto LAB6;

LAB8:    xsi_remove_dynamic_wait(t1, t11);
    t46 = (1 * 1000LL);
    xsi_process_wait(t1, t46);

LAB17:    t11 = (t1 + 88U);
    t12 = *((char **)t11);
    t28 = (t12 + 2480U);
    *((unsigned int *)t28) = 1U;
    t30 = (t1 + 88U);
    t33 = *((char **)t30);
    t36 = (t33 + 0U);
    getcontext(t36);
    t37 = (t1 + 88U);
    t38 = *((char **)t37);
    t39 = (t38 + 2480U);
    t14 = *((unsigned int *)t39);
    if (t14 == 1)
        goto LAB18;

LAB19:    t40 = (t1 + 88U);
    t41 = *((char **)t40);
    t42 = (t41 + 2480U);
    *((unsigned int *)t42) = 3U;

LAB15:
LAB16:
LAB14:
LAB1:    return;
LAB12:    xsi_saveStackAndSuspend(t1);
    goto LAB13;

LAB18:    xsi_saveStackAndSuspend(t1);
    goto LAB19;

}

void work_a_0764282570_3212880686_sub_2452148843_54575813(char *t0, char *t1)
{
    char t10[16];
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    char *t11;
    char *t12;
    int t13;
    unsigned int t14;

LAB0:    t4 = (t0 + 6848);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)2;
    xsi_driver_first_trans_fast(t4);
    t4 = (t0 + 6912);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)2;
    xsi_driver_first_trans_fast(t4);
    t4 = (t0 + 12125);
    t6 = (t0 + 12127);
    t8 = (t0 + 12131);
    t11 = (t10 + 0U);
    t12 = (t11 + 0U);
    *((int *)t12) = 1;
    t12 = (t11 + 4U);
    *((int *)t12) = 5;
    t12 = (t11 + 8U);
    *((int *)t12) = 1;
    t13 = (5 - 1);
    t14 = (t13 * 1);
    t14 = (t14 + 1);
    t12 = (t11 + 12U);
    *((unsigned int *)t12) = t14;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t4, (unsigned char)2, t6, t8, t10);
    t4 = (t0 + 6848);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)3;
    xsi_driver_first_trans_fast(t4);
    t4 = (t0 + 12136);
    t6 = (t0 + 12138);
    t8 = (t0 + 12142);
    t11 = (t10 + 0U);
    t12 = (t11 + 0U);
    *((int *)t12) = 1;
    t12 = (t11 + 4U);
    *((int *)t12) = 13;
    t12 = (t11 + 8U);
    *((int *)t12) = 1;
    t13 = (13 - 1);
    t14 = (t13 * 1);
    t14 = (t14 + 1);
    t12 = (t11 + 12U);
    *((unsigned int *)t12) = t14;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t4, (unsigned char)2, t6, t8, t10);

LAB1:    return;
}

void work_a_0764282570_3212880686_sub_1557134977_54575813(char *t0, char *t1, char *t2, char *t3, char *t4, unsigned char t5, char *t6)
{
    char t8[72];
    char t9[16];
    char t14[16];
    char t17[16];
    char t20[16];
    char t38[16];
    char *t10;
    char *t11;
    int t12;
    unsigned int t13;
    char *t15;
    int t16;
    char *t18;
    int t19;
    char *t21;
    int t22;
    unsigned char t23;
    char *t24;
    char *t25;
    unsigned char t26;
    char *t27;
    char *t28;
    unsigned char t29;
    char *t30;
    char *t31;
    char *t32;
    unsigned char t33;
    char *t34;
    char *t35;
    char *t36;
    char *t37;
    char *t39;
    unsigned int t40;
    unsigned int t41;
    char *t42;
    char *t43;
    char *t44;
    char *t45;

LAB0:    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 3;
    t11 = (t10 + 4U);
    *((int *)t11) = 0;
    t11 = (t10 + 8U);
    *((int *)t11) = -1;
    t12 = (0 - 3);
    t13 = (t12 * -1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    t11 = (t14 + 0U);
    t15 = (t11 + 0U);
    *((int *)t15) = 1;
    t15 = (t11 + 4U);
    *((int *)t15) = 0;
    t15 = (t11 + 8U);
    *((int *)t15) = -1;
    t16 = (0 - 1);
    t13 = (t16 * -1);
    t13 = (t13 + 1);
    t15 = (t11 + 12U);
    *((unsigned int *)t15) = t13;
    t15 = (t17 + 0U);
    t18 = (t15 + 0U);
    *((int *)t18) = 2;
    t18 = (t15 + 4U);
    *((int *)t18) = 0;
    t18 = (t15 + 8U);
    *((int *)t18) = -1;
    t19 = (0 - 2);
    t13 = (t19 * -1);
    t13 = (t13 + 1);
    t18 = (t15 + 12U);
    *((unsigned int *)t18) = t13;
    t18 = (t20 + 0U);
    t21 = (t18 + 0U);
    *((int *)t21) = 7;
    t21 = (t18 + 4U);
    *((int *)t21) = 0;
    t21 = (t18 + 8U);
    *((int *)t21) = -1;
    t22 = (0 - 7);
    t13 = (t22 * -1);
    t13 = (t13 + 1);
    t21 = (t18 + 12U);
    *((unsigned int *)t21) = t13;
    t21 = (t8 + 4U);
    t23 = (t2 != 0);
    if (t23 == 1)
        goto LAB3;

LAB2:    t24 = (t8 + 12U);
    *((char **)t24) = t9;
    t25 = (t8 + 20U);
    t26 = (t3 != 0);
    if (t26 == 1)
        goto LAB5;

LAB4:    t27 = (t8 + 28U);
    *((char **)t27) = t14;
    t28 = (t8 + 36U);
    t29 = (t4 != 0);
    if (t29 == 1)
        goto LAB7;

LAB6:    t30 = (t8 + 44U);
    *((char **)t30) = t17;
    t31 = (t8 + 52U);
    *((unsigned char *)t31) = t5;
    t32 = (t8 + 53U);
    t33 = (t6 != 0);
    if (t33 == 1)
        goto LAB9;

LAB8:    t34 = (t8 + 61U);
    *((char **)t34) = t20;
    work_a_0764282570_3212880686_sub_2452148843_54575813(t0, t1);
    t10 = (t0 + 7296);
    t11 = (t10 + 56U);
    t15 = *((char **)t11);
    t18 = (t15 + 56U);
    t35 = *((char **)t18);
    t36 = (t0 + 11848U);
    t37 = (t36 + 12U);
    t13 = *((unsigned int *)t37);
    t13 = (t13 * 1U);
    memcpy(t35, t4, t13);
    xsi_driver_first_trans_fast(t10);
    t10 = (t0 + 7232);
    t11 = (t10 + 56U);
    t15 = *((char **)t11);
    t18 = (t15 + 56U);
    t35 = *((char **)t18);
    t36 = (t0 + 11864U);
    t37 = (t36 + 12U);
    t13 = *((unsigned int *)t37);
    t13 = (t13 * 1U);
    memcpy(t35, t2, t13);
    xsi_driver_first_trans_fast(t10);
    t10 = (t0 + 6912);
    t11 = (t10 + 56U);
    t15 = *((char **)t11);
    t18 = (t15 + 56U);
    t35 = *((char **)t18);
    *((unsigned char *)t35) = (unsigned char)3;
    xsi_driver_first_trans_fast(t10);
    t10 = (t0 + 12155);
    t15 = (t0 + 12157);
    t35 = (t0 + 12161);
    t37 = (t38 + 0U);
    t39 = (t37 + 0U);
    *((int *)t39) = 1;
    t39 = (t37 + 4U);
    *((int *)t39) = 12;
    t39 = (t37 + 8U);
    *((int *)t39) = 1;
    t12 = (12 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t39 = (t37 + 12U);
    *((unsigned int *)t39) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t10, (unsigned char)2, t15, t35, t38);
    t10 = (t0 + 12173);
    t15 = (t0 + 12175);
    t35 = (t0 + 12179);
    t37 = (t38 + 0U);
    t39 = (t37 + 0U);
    *((int *)t39) = 1;
    t39 = (t37 + 4U);
    *((int *)t39) = 14;
    t39 = (t37 + 8U);
    *((int *)t39) = 1;
    t12 = (14 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t39 = (t37 + 12U);
    *((unsigned int *)t39) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)3, t10, (unsigned char)2, t15, t35, t38);
    t10 = (t14 + 12U);
    t13 = *((unsigned int *)t10);
    t13 = (t13 * 1U);
    t11 = (char *)alloca(t13);
    memcpy(t11, t3, t13);
    t15 = (t9 + 12U);
    t40 = *((unsigned int *)t15);
    t40 = (t40 * 1U);
    t18 = (char *)alloca(t40);
    memcpy(t18, t2, t40);
    t35 = (t0 + 12193);
    t37 = (t38 + 0U);
    t39 = (t37 + 0U);
    *((int *)t39) = 1;
    t39 = (t37 + 4U);
    *((int *)t39) = 6;
    t39 = (t37 + 8U);
    *((int *)t39) = 1;
    t12 = (6 - 1);
    t41 = (t12 * 1);
    t41 = (t41 + 1);
    t39 = (t37 + 12U);
    *((unsigned int *)t39) = t41;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t11, (unsigned char)2, t18, t35, t38);
    t10 = (t0 + 12199);
    t35 = (t9 + 12U);
    t13 = *((unsigned int *)t35);
    t13 = (t13 * 1U);
    t36 = (char *)alloca(t13);
    memcpy(t36, t2, t13);
    t37 = (t0 + 12201);
    t42 = (t38 + 0U);
    t43 = (t42 + 0U);
    *((int *)t43) = 1;
    t43 = (t42 + 4U);
    *((int *)t43) = 19;
    t43 = (t42 + 8U);
    *((int *)t43) = 1;
    t12 = (19 - 1);
    t40 = (t12 * 1);
    t40 = (t40 + 1);
    t43 = (t42 + 12U);
    *((unsigned int *)t43) = t40;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t10, (unsigned char)3, t36, t37, t38);
    t10 = (t0 + 12220);
    t35 = (t0 + 12222);
    t39 = (t0 + 12226);
    t43 = (t38 + 0U);
    t44 = (t43 + 0U);
    *((int *)t44) = 1;
    t44 = (t43 + 4U);
    *((int *)t44) = 7;
    t44 = (t43 + 8U);
    *((int *)t44) = 1;
    t12 = (7 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t44 = (t43 + 12U);
    *((unsigned int *)t44) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t10, (unsigned char)2, t35, t39, t38);
    t10 = (t0 + 12233);
    t35 = (t0 + 12235);
    t39 = (t0 + 12239);
    t43 = (t38 + 0U);
    t44 = (t43 + 0U);
    *((int *)t44) = 1;
    t44 = (t43 + 4U);
    *((int *)t44) = 7;
    t44 = (t43 + 8U);
    *((int *)t44) = 1;
    t12 = (7 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t44 = (t43 + 12U);
    *((unsigned int *)t44) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t10, (unsigned char)2, t35, t39, t38);
    t10 = (t0 + 12246);
    t35 = (t0 + 12248);
    t39 = (t0 + 12252);
    t43 = (t38 + 0U);
    t44 = (t43 + 0U);
    *((int *)t44) = 1;
    t44 = (t43 + 4U);
    *((int *)t44) = 7;
    t44 = (t43 + 8U);
    *((int *)t44) = 1;
    t12 = (7 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t44 = (t43 + 12U);
    *((unsigned int *)t44) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t10, (unsigned char)2, t35, t39, t38);
    t10 = (t0 + 12259);
    t35 = (t38 + 0U);
    t37 = (t35 + 0U);
    *((int *)t37) = 1;
    t37 = (t35 + 4U);
    *((int *)t37) = 18;
    t37 = (t35 + 8U);
    *((int *)t37) = 1;
    t12 = (18 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t37 = (t35 + 12U);
    *((unsigned int *)t37) = t13;
    work_a_0764282570_3212880686_sub_3271358481_54575813(t0, t1, t10, t38);
    t10 = (t0 + 2312U);
    t15 = *((char **)t10);
    t10 = (t0 + 11880U);
    t23 = work_a_0764282570_3212880686_sub_352678364_3057020925(t0, t15, t10);
    t26 = (!(t23));
    if (t26 != 0)
        goto LAB10;

LAB12:
LAB11:    if (t5 != 0)
        goto LAB13;

LAB15:
LAB14:    t10 = (t0 + 6912);
    t15 = (t10 + 56U);
    t35 = *((char **)t15);
    t37 = (t35 + 56U);
    t39 = *((char **)t37);
    *((unsigned char *)t39) = (unsigned char)2;
    xsi_driver_first_trans_fast(t10);
    t10 = (t0 + 12369);
    t35 = (t0 + 7232);
    t37 = (t35 + 56U);
    t39 = *((char **)t37);
    t42 = (t39 + 56U);
    t43 = *((char **)t42);
    t44 = (t0 + 11864U);
    t45 = (t44 + 12U);
    t13 = *((unsigned int *)t45);
    t13 = (t13 * 1U);
    memcpy(t43, t10, t13);
    xsi_driver_first_trans_fast(t35);
    t10 = (t0 + 12373);
    t35 = (t0 + 12375);
    t39 = (t0 + 12379);
    t43 = (t38 + 0U);
    t44 = (t43 + 0U);
    *((int *)t44) = 1;
    t44 = (t43 + 4U);
    *((int *)t44) = 10;
    t44 = (t43 + 8U);
    *((int *)t44) = 1;
    t12 = (10 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t44 = (t43 + 12U);
    *((unsigned int *)t44) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t10, (unsigned char)2, t35, t39, t38);
    t10 = (t0 + 12389);
    t35 = (t0 + 12391);
    t39 = (t0 + 12395);
    t43 = (t38 + 0U);
    t44 = (t43 + 0U);
    *((int *)t44) = 1;
    t44 = (t43 + 4U);
    *((int *)t44) = 16;
    t44 = (t43 + 8U);
    *((int *)t44) = 1;
    t12 = (16 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t44 = (t43 + 12U);
    *((unsigned int *)t44) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t10, (unsigned char)2, t35, t39, t38);
    t10 = (t0 + 12411);
    t35 = (t38 + 0U);
    t37 = (t35 + 0U);
    *((int *)t37) = 1;
    t37 = (t35 + 4U);
    *((int *)t37) = 19;
    t37 = (t35 + 8U);
    *((int *)t37) = 1;
    t12 = (19 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t37 = (t35 + 12U);
    *((unsigned int *)t37) = t13;
    work_a_0764282570_3212880686_sub_3271358481_54575813(t0, t1, t10, t38);

LAB1:    return;
LAB3:    *((char **)t21) = t2;
    goto LAB2;

LAB5:    *((char **)t25) = t3;
    goto LAB4;

LAB7:    *((char **)t28) = t4;
    goto LAB6;

LAB9:    *((char **)t32) = t6;
    goto LAB8;

LAB10:    t35 = (t0 + 5168U);
    t37 = *((char **)t35);
    t12 = *((int *)t37);
    t16 = (t12 + 1);
    t35 = (t0 + 5168U);
    t39 = *((char **)t35);
    t35 = (t39 + 0);
    *((int *)t35) = t16;
    t10 = (t0 + 12277);
    xsi_report(t10, 55U, (unsigned char)1);
    goto LAB11;

LAB13:    t10 = (t0 + 2312U);
    t15 = *((char **)t10);
    t10 = (t0 + 11880U);
    t35 = (t10 + 12U);
    t13 = *((unsigned int *)t35);
    t13 = (t13 * 1U);
    t37 = (t20 + 12U);
    t40 = *((unsigned int *)t37);
    t40 = (t40 * 1U);
    t23 = 1;
    if (t13 == t40)
        goto LAB18;

LAB19:    t23 = 0;

LAB20:    if (t23 == 0)
        goto LAB16;

LAB17:    goto LAB14;

LAB16:    t43 = (t0 + 12332);
    xsi_report(t43, 37U, (unsigned char)3);
    goto LAB17;

LAB18:    t41 = 0;

LAB21:    if (t41 < t13)
        goto LAB22;
    else
        goto LAB20;

LAB22:    t39 = (t15 + t41);
    t42 = (t6 + t41);
    if (*((unsigned char *)t39) != *((unsigned char *)t42))
        goto LAB19;

LAB23:    t41 = (t41 + 1);
    goto LAB21;

}

void work_a_0764282570_3212880686_sub_890385419_54575813(char *t0, char *t1, char *t2)
{
    char t4[24];
    char t5[16];
    char t18[16];
    char *t6;
    char *t7;
    int t8;
    unsigned int t9;
    unsigned char t10;
    char *t11;
    char *t12;
    char *t13;
    char *t14;
    char *t15;
    char *t16;
    char *t17;
    char *t19;

LAB0:    t6 = (t5 + 0U);
    t7 = (t6 + 0U);
    *((int *)t7) = 3;
    t7 = (t6 + 4U);
    *((int *)t7) = 0;
    t7 = (t6 + 8U);
    *((int *)t7) = -1;
    t8 = (0 - 3);
    t9 = (t8 * -1);
    t9 = (t9 + 1);
    t7 = (t6 + 12U);
    *((unsigned int *)t7) = t9;
    t7 = (t4 + 4U);
    t10 = (t2 != 0);
    if (t10 == 1)
        goto LAB3;

LAB2:    t11 = (t4 + 12U);
    *((char **)t11) = t5;
    work_a_0764282570_3212880686_sub_2452148843_54575813(t0, t1);
    t6 = (t0 + 7232);
    t12 = (t6 + 56U);
    t13 = *((char **)t12);
    t14 = (t13 + 56U);
    t15 = *((char **)t14);
    t16 = (t0 + 11864U);
    t17 = (t16 + 12U);
    t9 = *((unsigned int *)t17);
    t9 = (t9 * 1U);
    memcpy(t15, t2, t9);
    xsi_driver_first_trans_fast(t6);
    t6 = (t0 + 6912);
    t12 = (t6 + 56U);
    t13 = *((char **)t12);
    t14 = (t13 + 56U);
    t15 = *((char **)t14);
    *((unsigned char *)t15) = (unsigned char)3;
    xsi_driver_first_trans_fast(t6);
    t6 = (t0 + 12430);
    t13 = (t0 + 12432);
    t15 = (t0 + 12436);
    t17 = (t18 + 0U);
    t19 = (t17 + 0U);
    *((int *)t19) = 1;
    t19 = (t17 + 4U);
    *((int *)t19) = 19;
    t19 = (t17 + 8U);
    *((int *)t19) = 1;
    t8 = (19 - 1);
    t9 = (t8 * 1);
    t9 = (t9 + 1);
    t19 = (t17 + 12U);
    *((unsigned int *)t19) = t9;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t6, (unsigned char)2, t13, t15, t18);
    t6 = (t0 + 12455);
    t13 = (t0 + 12457);
    t15 = (t0 + 12461);
    t17 = (t18 + 0U);
    t19 = (t17 + 0U);
    *((int *)t19) = 1;
    t19 = (t17 + 4U);
    *((int *)t19) = 19;
    t19 = (t17 + 8U);
    *((int *)t19) = 1;
    t8 = (19 - 1);
    t9 = (t8 * 1);
    t9 = (t9 + 1);
    t19 = (t17 + 12U);
    *((unsigned int *)t19) = t9;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t1, (unsigned char)2, t6, (unsigned char)2, t13, t15, t18);

LAB1:    return;
LAB3:    *((char **)t7) = t2;
    goto LAB2;

}

static void work_a_0764282570_3212880686_p_1(char *t0)
{
    char t9[16];
    char t14[8];
    char t15[8];
    char *t1;
    char *t2;
    char *t3;
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    char *t10;
    char *t11;
    int t12;
    unsigned int t13;
    unsigned char t16;

LAB0:    t1 = (t0 + 6400U);
    t2 = *((char **)t1);
    if (t2 == 0)
        goto LAB2;

LAB3:    goto *t2;

LAB2:    xsi_set_current_line(181, ng0);
    t2 = (t0 + 6208);
    work_a_0764282570_3212880686_sub_2452148843_54575813(t0, t2);
    xsi_set_current_line(182, ng0);
    t2 = (t0 + 12480);
    t4 = (t0 + 7232);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 4U);
    xsi_driver_first_trans_fast(t4);
    xsi_set_current_line(183, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12484);
    t5 = (t0 + 12486);
    t7 = (t0 + 12490);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 26;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (26 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(184, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12516);
    t5 = (t0 + 12518);
    t7 = (t0 + 12522);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 13;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (13 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(188, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12535);
    t5 = (t0 + 12539);
    t7 = (t0 + 12541);
    t10 = (t0 + 12544);
    memcpy(t14, t10, 8U);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t14);
    xsi_set_current_line(189, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12552);
    t5 = (t0 + 12556);
    t7 = (t0 + 12558);
    t10 = (t0 + 12561);
    memcpy(t15, t10, 8U);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t15);
    xsi_set_current_line(192, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12569);
    t5 = (t0 + 12573);
    t7 = (t0 + 12575);
    t10 = (t0 + 12578);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(193, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12586);
    t5 = (t0 + 12590);
    t7 = (t0 + 12592);
    t10 = (t0 + 12595);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(194, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12603);
    t5 = (t0 + 12607);
    t7 = (t0 + 12609);
    t10 = (t0 + 12612);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(195, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12620);
    t5 = (t0 + 12624);
    t7 = (t0 + 12626);
    t10 = (t0 + 12629);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(198, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12637);
    t5 = (t0 + 12641);
    t7 = (t0 + 12643);
    t10 = (t0 + 12646);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(199, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12654);
    t5 = (t0 + 12658);
    t7 = (t0 + 12660);
    t10 = (t0 + 12663);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(200, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12671);
    t5 = (t0 + 12675);
    t7 = (t0 + 12677);
    t10 = (t0 + 12680);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(201, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12688);
    t5 = (t0 + 12692);
    t7 = (t0 + 12694);
    t10 = (t0 + 12697);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(202, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12705);
    t5 = (t0 + 12709);
    t7 = (t0 + 12711);
    t10 = (t0 + 12714);
    work_a_0764282570_3212880686_sub_1557134977_54575813(t0, t2, t3, t5, t7, (unsigned char)0, t10);
    xsi_set_current_line(205, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12722);
    work_a_0764282570_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(206, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12726);
    work_a_0764282570_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(207, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12730);
    work_a_0764282570_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(208, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12734);
    work_a_0764282570_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(209, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12738);
    work_a_0764282570_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(212, ng0);
    t2 = (t0 + 6208);
    work_a_0764282570_3212880686_sub_2452148843_54575813(t0, t2);
    xsi_set_current_line(213, ng0);
    t2 = (t0 + 12742);
    t4 = (t0 + 7232);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 4U);
    xsi_driver_first_trans_fast(t4);
    xsi_set_current_line(214, ng0);
    t2 = (t0 + 6912);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)3;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(215, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12746);
    t5 = (t0 + 12748);
    t7 = (t0 + 12752);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 18;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (18 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(216, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12770);
    t5 = (t0 + 12772);
    t7 = (t0 + 12776);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 17;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (17 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)3, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(217, ng0);
    t2 = (t0 + 12793);
    t4 = (t0 + 7232);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 4U);
    xsi_driver_first_trans_fast(t4);
    xsi_set_current_line(218, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12797);
    t5 = (t0 + 12799);
    t7 = (t0 + 12803);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 21;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (21 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(219, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12824);
    t5 = (t0 + 12826);
    t7 = (t0 + 12830);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 16;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (16 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(222, ng0);
    t2 = (t0 + 6208);
    work_a_0764282570_3212880686_sub_2452148843_54575813(t0, t2);
    xsi_set_current_line(223, ng0);
    t2 = (t0 + 12846);
    t4 = (t0 + 7232);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 4U);
    xsi_driver_first_trans_fast(t4);
    xsi_set_current_line(224, ng0);
    t2 = (t0 + 6912);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)3;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(225, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12850);
    t5 = (t0 + 12852);
    t7 = (t0 + 12856);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 15;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (15 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(226, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12871);
    t5 = (t0 + 12873);
    t7 = (t0 + 12877);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 15;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (15 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)3, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(227, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12892);
    t5 = (t0 + 12894);
    t7 = (t0 + 12898);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 17;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (17 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(228, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12915);
    t5 = (t0 + 12917);
    t7 = (t0 + 12921);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 12;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (12 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_1275814570_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)3, t5, t7, t9);
    xsi_set_current_line(229, ng0);
    t2 = (t0 + 6848);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(230, ng0);
    t2 = (t0 + 6912);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(231, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12933);
    t5 = (t0 + 12935);
    t7 = (t0 + 12939);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 24;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (24 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(232, ng0);
    t2 = (t0 + 6848);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)3;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(233, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12963);
    t5 = (t0 + 12965);
    t7 = (t0 + 12969);
    t10 = (t9 + 0U);
    t11 = (t10 + 0U);
    *((int *)t11) = 1;
    t11 = (t10 + 4U);
    *((int *)t11) = 11;
    t11 = (t10 + 8U);
    *((int *)t11) = 1;
    t12 = (11 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t11 = (t10 + 12U);
    *((unsigned int *)t11) = t13;
    work_a_0764282570_3212880686_sub_2722596283_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t9);
    xsi_set_current_line(234, ng0);
    t2 = (t0 + 6208);
    t3 = (t0 + 12980);
    t5 = (t9 + 0U);
    t6 = (t5 + 0U);
    *((int *)t6) = 1;
    t6 = (t5 + 4U);
    *((int *)t6) = 12;
    t6 = (t5 + 8U);
    *((int *)t6) = 1;
    t12 = (12 - 1);
    t13 = (t12 * 1);
    t13 = (t13 + 1);
    t6 = (t5 + 12U);
    *((unsigned int *)t6) = t13;
    work_a_0764282570_3212880686_sub_3271358481_54575813(t0, t2, t3, t9);
    xsi_set_current_line(236, ng0);
    t2 = (t0 + 7360);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)1;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(237, ng0);
    t2 = (t0 + 5168U);
    t3 = *((char **)t2);
    t12 = *((int *)t3);
    t16 = (t12 == 0);
    if (t16 == 0)
        goto LAB4;

LAB5:    xsi_set_current_line(240, ng0);
    if ((unsigned char)0 != 0)
        goto LAB6;

LAB8:    xsi_set_current_line(244, ng0);
    t2 = (t0 + 13104);
    xsi_report(t2, 60U, (unsigned char)0);

LAB7:    xsi_set_current_line(247, ng0);

LAB11:    *((char **)t1) = &&LAB12;

LAB1:    return;
LAB4:    t2 = (t0 + 12992);
    xsi_report(t2, 54U, (unsigned char)3);
    goto LAB5;

LAB6:    xsi_set_current_line(241, ng0);
    t2 = (t0 + 13046);
    xsi_report(t2, 58U, (unsigned char)0);
    goto LAB7;

LAB9:    goto LAB2;

LAB10:    goto LAB9;

LAB12:    goto LAB10;

}


extern void work_a_0764282570_3212880686_init()
{
	static char *pe[] = {(void *)work_a_0764282570_3212880686_p_0,(void *)work_a_0764282570_3212880686_p_1};
	static char *se[] = {(void *)work_a_0764282570_3212880686_sub_352678364_3057020925,(void *)work_a_0764282570_3212880686_sub_3271358481_54575813,(void *)work_a_0764282570_3212880686_sub_1275814570_54575813,(void *)work_a_0764282570_3212880686_sub_2722596283_54575813,(void *)work_a_0764282570_3212880686_sub_2452148843_54575813,(void *)work_a_0764282570_3212880686_sub_1557134977_54575813,(void *)work_a_0764282570_3212880686_sub_890385419_54575813};
	xsi_register_didat("work_a_0764282570_3212880686", "isim/tb_mealy_system_top_modle_isim_beh.exe.sim/work/a_0764282570_3212880686.didat");
	xsi_register_executes(pe);
	xsi_register_subprogram_executes(se);
}
