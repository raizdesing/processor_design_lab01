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
static const char *ng0 = "I:/Raiz/Desktop/Processor_Pre_Lab/lrp/lab1/tb_mealy_control_unit.vhd";
extern char *IEEE_P_2592010699;
extern char *STD_STANDARD;

unsigned char ieee_p_2592010699_sub_1744673427_503743352(char *, char *, unsigned int , unsigned int );


static void work_a_0946231850_3212880686_p_0(char *t0)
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

LAB0:    t1 = (t0 + 3592U);
    t2 = *((char **)t1);
    if (t2 == 0)
        goto LAB2;

LAB3:    goto *t2;

LAB2:    xsi_set_current_line(47, ng0);

LAB4:    t2 = (t0 + 2312U);
    t3 = *((char **)t2);
    t4 = *((unsigned char *)t3);
    t5 = (!(t4));
    if (t5 != 0)
        goto LAB5;

LAB7:    xsi_set_current_line(55, ng0);
    t2 = (t0 + 4224);
    t3 = (t2 + 56U);
    t6 = *((char **)t3);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(56, ng0);

LAB18:    *((char **)t1) = &&LAB19;

LAB1:    return;
LAB5:    xsi_set_current_line(48, ng0);
    t2 = (t0 + 4224);
    t6 = (t2 + 56U);
    t7 = *((char **)t6);
    t8 = (t7 + 56U);
    t9 = *((char **)t8);
    *((unsigned char *)t9) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(49, ng0);
    t2 = (t0 + 2608U);
    t3 = *((char **)t2);
    t10 = *((int64 *)t3);
    t11 = (t10 / 2);
    t2 = (t0 + 3400);
    xsi_process_wait(t2, t11);

LAB10:    *((char **)t1) = &&LAB11;
    goto LAB1;

LAB6:;
LAB8:    xsi_set_current_line(51, ng0);
    t2 = (t0 + 4224);
    t3 = (t2 + 56U);
    t6 = *((char **)t3);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)3;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(52, ng0);
    t2 = (t0 + 2608U);
    t3 = *((char **)t2);
    t10 = *((int64 *)t3);
    t11 = (t10 / 2);
    t2 = (t0 + 3400);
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

void work_a_0946231850_3212880686_sub_2033424711_54575813(char *t0, char *t1)
{
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    char *t9;
    char *t10;
    char *t11;
    char *t12;
    char *t13;
    char *t14;
    unsigned int t15;
    char *t16;
    char *t17;
    char *t18;
    char *t19;
    unsigned char t20;
    int64 t21;

LAB0:    t4 = (t0 + 1472U);
    xsi_add_dynamic_wait(t1, t4, -1, -1);

LAB5:    t5 = (t1 + 224U);
    t5 = *((char **)t5);
    xsi_wp_set_status(t5, 1);
    t6 = (t1 + 88U);
    t7 = *((char **)t6);
    t8 = (t7 + 2480U);
    *((unsigned int *)t8) = 1U;
    t9 = (t1 + 88U);
    t10 = *((char **)t9);
    t11 = (t10 + 0U);
    getcontext(t11);
    t12 = (t1 + 88U);
    t13 = *((char **)t12);
    t14 = (t13 + 2480U);
    t15 = *((unsigned int *)t14);
    if (t15 == 1)
        goto LAB6;

LAB7:    t16 = (t1 + 88U);
    t17 = *((char **)t16);
    t18 = (t17 + 2480U);
    *((unsigned int *)t18) = 3U;

LAB3:
LAB4:    t19 = (t0 + 1472U);
    t20 = ieee_p_2592010699_sub_1744673427_503743352(IEEE_P_2592010699, t19, 0U, 0U);
    if (t20 == 1)
        goto LAB2;
    else
        goto LAB5;

LAB2:    xsi_remove_dynamic_wait(t1, t4);
    t21 = (1 * 1000LL);
    xsi_process_wait(t1, t21);

LAB11:    t4 = (t1 + 88U);
    t5 = *((char **)t4);
    t6 = (t5 + 2480U);
    *((unsigned int *)t6) = 1U;
    t7 = (t1 + 88U);
    t8 = *((char **)t7);
    t9 = (t8 + 0U);
    getcontext(t9);
    t10 = (t1 + 88U);
    t11 = *((char **)t10);
    t12 = (t11 + 2480U);
    t15 = *((unsigned int *)t12);
    if (t15 == 1)
        goto LAB12;

LAB13:    t13 = (t1 + 88U);
    t14 = *((char **)t13);
    t16 = (t14 + 2480U);
    *((unsigned int *)t16) = 3U;

LAB9:
LAB10:
LAB8:
LAB1:    return;
LAB6:    xsi_saveStackAndSuspend(t1);
    goto LAB7;

LAB12:    xsi_saveStackAndSuspend(t1);
    goto LAB13;

}

void work_a_0946231850_3212880686_sub_1024835328_54575813(char *t0, char *t1, unsigned char t2, char *t3, unsigned char t4, char *t5, char *t6, char *t7)
{
    char t9[56];
    char t10[16];
    char t15[16];
    char t59[16];
    char t61[16];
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
    unsigned char t28;
    unsigned char t29;
    unsigned char t30;
    char *t31;
    char *t32;
    unsigned char t33;
    unsigned char t34;
    char *t35;
    char *t36;
    char *t37;
    unsigned int t38;
    unsigned char t39;
    unsigned int t40;
    char *t41;
    char *t42;
    char *t43;
    char *t44;
    unsigned char t45;
    unsigned char t46;
    char *t47;
    char *t48;
    unsigned int t49;
    char *t50;
    unsigned int t51;
    unsigned char t52;
    unsigned int t53;
    char *t54;
    char *t55;
    char *t56;
    char *t58;
    char *t60;
    char *t62;
    char *t63;
    int t64;
    unsigned int t65;
    unsigned int t66;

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
    t31 = (t0 + 1672U);
    t32 = *((char **)t31);
    t33 = *((unsigned char *)t32);
    t34 = (t33 == t2);
    if (t34 == 1)
        goto LAB16;

LAB17:    t30 = (unsigned char)0;

LAB18:    if (t30 == 1)
        goto LAB13;

LAB14:    t29 = (unsigned char)0;

LAB15:    if (t29 == 1)
        goto LAB10;

LAB11:    t28 = (unsigned char)0;

LAB12:    if (t28 == 0)
        goto LAB8;

LAB9:
LAB1:    return;
LAB3:    *((char **)t18) = t3;
    goto LAB2;

LAB5:    *((char **)t22) = t5;
    goto LAB4;

LAB7:    *((char **)t25) = t6;
    goto LAB6;

LAB8:    t56 = (t0 + 7205);
    t60 = ((STD_STANDARD) + 1008);
    t62 = (t61 + 0U);
    t63 = (t62 + 0U);
    *((int *)t63) = 1;
    t63 = (t62 + 4U);
    *((int *)t63) = 6;
    t63 = (t62 + 8U);
    *((int *)t63) = 1;
    t64 = (6 - 1);
    t65 = (t64 * 1);
    t65 = (t65 + 1);
    t63 = (t62 + 12U);
    *((unsigned int *)t63) = t65;
    t58 = xsi_base_array_concat(t58, t59, t60, (char)97, t56, t61, (char)97, t6, t7, (char)101);
    t63 = (t7 + 12U);
    t65 = *((unsigned int *)t63);
    t65 = (t65 * 1U);
    t66 = (6U + t65);
    xsi_report(t58, t66, (unsigned char)2);
    goto LAB9;

LAB10:    t43 = (t0 + 2152U);
    t47 = *((char **)t43);
    t43 = (t0 + 7156U);
    t48 = (t43 + 12U);
    t49 = *((unsigned int *)t48);
    t49 = (t49 * 1U);
    t50 = (t15 + 12U);
    t51 = *((unsigned int *)t50);
    t51 = (t51 * 1U);
    t52 = 1;
    if (t49 == t51)
        goto LAB25;

LAB26:    t52 = 0;

LAB27:    t28 = t52;
    goto LAB12;

LAB13:    t43 = (t0 + 1992U);
    t44 = *((char **)t43);
    t45 = *((unsigned char *)t44);
    t46 = (t45 == t4);
    t29 = t46;
    goto LAB15;

LAB16:    t31 = (t0 + 1832U);
    t35 = *((char **)t31);
    t31 = (t0 + 7140U);
    t36 = (t31 + 12U);
    t14 = *((unsigned int *)t36);
    t14 = (t14 * 1U);
    t37 = (t10 + 12U);
    t38 = *((unsigned int *)t37);
    t38 = (t38 * 1U);
    t39 = 1;
    if (t14 == t38)
        goto LAB19;

LAB20:    t39 = 0;

LAB21:    t30 = t39;
    goto LAB18;

LAB19:    t40 = 0;

LAB22:    if (t40 < t14)
        goto LAB23;
    else
        goto LAB21;

LAB23:    t41 = (t35 + t40);
    t42 = (t3 + t40);
    if (*((unsigned char *)t41) != *((unsigned char *)t42))
        goto LAB20;

LAB24:    t40 = (t40 + 1);
    goto LAB22;

LAB25:    t53 = 0;

LAB28:    if (t53 < t49)
        goto LAB29;
    else
        goto LAB27;

LAB29:    t54 = (t47 + t53);
    t55 = (t5 + t53);
    if (*((unsigned char *)t54) != *((unsigned char *)t55))
        goto LAB26;

LAB30:    t53 = (t53 + 1);
    goto LAB28;

}

void work_a_0946231850_3212880686_sub_2452148843_54575813(char *t0, char *t1)
{
    char t18[16];
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    int64 t9;
    char *t10;
    char *t11;
    char *t12;
    char *t13;
    unsigned int t14;
    char *t15;
    char *t16;
    char *t17;
    int t19;

LAB0:    t4 = (t0 + 4288);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)2;
    xsi_driver_first_trans_fast(t4);
    t4 = (t0 + 4352);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)2;
    xsi_driver_first_trans_fast(t4);
    t9 = (1 * 1000LL);
    xsi_process_wait(t1, t9);

LAB5:    t4 = (t1 + 88U);
    t5 = *((char **)t4);
    t6 = (t5 + 2480U);
    *((unsigned int *)t6) = 1U;
    t7 = (t1 + 88U);
    t8 = *((char **)t7);
    t10 = (t8 + 0U);
    getcontext(t10);
    t11 = (t1 + 88U);
    t12 = *((char **)t11);
    t13 = (t12 + 2480U);
    t14 = *((unsigned int *)t13);
    if (t14 == 1)
        goto LAB6;

LAB7:    t15 = (t1 + 88U);
    t16 = *((char **)t15);
    t17 = (t16 + 2480U);
    *((unsigned int *)t17) = 3U;

LAB3:
LAB4:
LAB2:    t4 = (t0 + 7211);
    t6 = (t0 + 7213);
    t8 = (t0 + 7217);
    t11 = (t18 + 0U);
    t12 = (t11 + 0U);
    *((int *)t12) = 1;
    t12 = (t11 + 4U);
    *((int *)t12) = 5;
    t12 = (t11 + 8U);
    *((int *)t12) = 1;
    t19 = (5 - 1);
    t14 = (t19 * 1);
    t14 = (t14 + 1);
    t12 = (t11 + 12U);
    *((unsigned int *)t12) = t14;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t4, (unsigned char)2, t6, t8, t18);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t1);
    t4 = (t0 + 4288);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)3;
    xsi_driver_first_trans_fast(t4);
    t9 = (1 * 1000LL);
    xsi_process_wait(t1, t9);

LAB11:    t4 = (t1 + 88U);
    t5 = *((char **)t4);
    t6 = (t5 + 2480U);
    *((unsigned int *)t6) = 1U;
    t7 = (t1 + 88U);
    t8 = *((char **)t7);
    t10 = (t8 + 0U);
    getcontext(t10);
    t11 = (t1 + 88U);
    t12 = *((char **)t11);
    t13 = (t12 + 2480U);
    t14 = *((unsigned int *)t13);
    if (t14 == 1)
        goto LAB12;

LAB13:    t15 = (t1 + 88U);
    t16 = *((char **)t15);
    t17 = (t16 + 2480U);
    *((unsigned int *)t17) = 3U;

LAB9:
LAB10:
LAB8:
LAB1:    return;
LAB6:    xsi_saveStackAndSuspend(t1);
    goto LAB7;

LAB12:    xsi_saveStackAndSuspend(t1);
    goto LAB13;

}

void work_a_0946231850_3212880686_sub_948636137_54575813(char *t0, char *t1, char *t2, char *t3)
{
    char t5[40];
    char t6[16];
    char t11[16];
    char t30[16];
    char *t7;
    char *t8;
    int t9;
    unsigned int t10;
    char *t12;
    int t13;
    unsigned char t14;
    char *t15;
    char *t16;
    unsigned char t17;
    char *t18;
    char *t19;
    char *t20;
    char *t21;
    char *t22;
    char *t23;
    int64 t24;
    char *t25;
    char *t26;
    char *t27;
    char *t28;
    char *t29;
    unsigned int t31;
    unsigned int t32;

LAB0:    t7 = (t6 + 0U);
    t8 = (t7 + 0U);
    *((int *)t8) = 3;
    t8 = (t7 + 4U);
    *((int *)t8) = 0;
    t8 = (t7 + 8U);
    *((int *)t8) = -1;
    t9 = (0 - 3);
    t10 = (t9 * -1);
    t10 = (t10 + 1);
    t8 = (t7 + 12U);
    *((unsigned int *)t8) = t10;
    t8 = (t11 + 0U);
    t12 = (t8 + 0U);
    *((int *)t12) = 1;
    t12 = (t8 + 4U);
    *((int *)t12) = 0;
    t12 = (t8 + 8U);
    *((int *)t12) = -1;
    t13 = (0 - 1);
    t10 = (t13 * -1);
    t10 = (t10 + 1);
    t12 = (t8 + 12U);
    *((unsigned int *)t12) = t10;
    t12 = (t5 + 4U);
    t14 = (t2 != 0);
    if (t14 == 1)
        goto LAB3;

LAB2:    t15 = (t5 + 12U);
    *((char **)t15) = t6;
    t16 = (t5 + 20U);
    t17 = (t3 != 0);
    if (t17 == 1)
        goto LAB5;

LAB4:    t18 = (t5 + 28U);
    *((char **)t18) = t11;
    work_a_0946231850_3212880686_sub_2452148843_54575813(t0, t1);
    t7 = (t0 + 4416);
    t8 = (t7 + 56U);
    t19 = *((char **)t8);
    t20 = (t19 + 56U);
    t21 = *((char **)t20);
    t22 = (t0 + 7124U);
    t23 = (t22 + 12U);
    t10 = *((unsigned int *)t23);
    t10 = (t10 * 1U);
    memcpy(t21, t2, t10);
    xsi_driver_first_trans_fast(t7);
    t7 = (t0 + 4352);
    t8 = (t7 + 56U);
    t19 = *((char **)t8);
    t20 = (t19 + 56U);
    t21 = *((char **)t20);
    *((unsigned char *)t21) = (unsigned char)3;
    xsi_driver_first_trans_fast(t7);
    t24 = (1 * 1000LL);
    xsi_process_wait(t1, t24);

LAB9:    t7 = (t1 + 88U);
    t8 = *((char **)t7);
    t19 = (t8 + 2480U);
    *((unsigned int *)t19) = 1U;
    t20 = (t1 + 88U);
    t21 = *((char **)t20);
    t22 = (t21 + 0U);
    getcontext(t22);
    t23 = (t1 + 88U);
    t25 = *((char **)t23);
    t26 = (t25 + 2480U);
    t10 = *((unsigned int *)t26);
    if (t10 == 1)
        goto LAB10;

LAB11:    t27 = (t1 + 88U);
    t28 = *((char **)t27);
    t29 = (t28 + 2480U);
    *((unsigned int *)t29) = 3U;

LAB7:
LAB8:
LAB6:    t7 = (t0 + 7222);
    t19 = (t0 + 7224);
    t21 = (t0 + 7228);
    t23 = (t30 + 0U);
    t25 = (t23 + 0U);
    *((int *)t25) = 1;
    t25 = (t23 + 4U);
    *((int *)t25) = 12;
    t25 = (t23 + 8U);
    *((int *)t25) = 1;
    t9 = (12 - 1);
    t10 = (t9 * 1);
    t10 = (t10 + 1);
    t25 = (t23 + 12U);
    *((unsigned int *)t25) = t10;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t7, (unsigned char)2, t19, t21, t30);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t1);
    t7 = (t0 + 7240);
    t19 = (t0 + 7242);
    t21 = (t0 + 7246);
    t23 = (t30 + 0U);
    t25 = (t23 + 0U);
    *((int *)t25) = 1;
    t25 = (t23 + 4U);
    *((int *)t25) = 4;
    t25 = (t23 + 8U);
    *((int *)t25) = 1;
    t9 = (4 - 1);
    t10 = (t9 * 1);
    t10 = (t10 + 1);
    t25 = (t23 + 12U);
    *((unsigned int *)t25) = t10;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)3, t7, (unsigned char)2, t19, t21, t30);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t1);
    t7 = (t11 + 12U);
    t10 = *((unsigned int *)t7);
    t10 = (t10 * 1U);
    t8 = (char *)alloca(t10);
    memcpy(t8, t3, t10);
    t19 = (t6 + 12U);
    t31 = *((unsigned int *)t19);
    t31 = (t31 * 1U);
    t20 = (char *)alloca(t31);
    memcpy(t20, t2, t31);
    t21 = (t0 + 7250);
    t23 = (t30 + 0U);
    t25 = (t23 + 0U);
    *((int *)t25) = 1;
    t25 = (t23 + 4U);
    *((int *)t25) = 6;
    t25 = (t23 + 8U);
    *((int *)t25) = 1;
    t9 = (6 - 1);
    t32 = (t9 * 1);
    t32 = (t32 + 1);
    t25 = (t23 + 12U);
    *((unsigned int *)t25) = t32;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t8, (unsigned char)2, t20, t21, t30);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t1);
    t7 = (t0 + 7256);
    t21 = (t6 + 12U);
    t10 = *((unsigned int *)t21);
    t10 = (t10 * 1U);
    t22 = (char *)alloca(t10);
    memcpy(t22, t2, t10);
    t23 = (t0 + 7258);
    t26 = (t30 + 0U);
    t27 = (t26 + 0U);
    *((int *)t27) = 1;
    t27 = (t26 + 4U);
    *((int *)t27) = 7;
    t27 = (t26 + 8U);
    *((int *)t27) = 1;
    t9 = (7 - 1);
    t31 = (t9 * 1);
    t31 = (t31 + 1);
    t27 = (t26 + 12U);
    *((unsigned int *)t27) = t31;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t7, (unsigned char)3, t22, t23, t30);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t1);
    t7 = (t0 + 7265);
    t21 = (t0 + 7267);
    t25 = (t0 + 7271);
    t27 = (t30 + 0U);
    t28 = (t27 + 0U);
    *((int *)t28) = 1;
    t28 = (t27 + 4U);
    *((int *)t28) = 5;
    t28 = (t27 + 8U);
    *((int *)t28) = 1;
    t9 = (5 - 1);
    t10 = (t9 * 1);
    t10 = (t10 + 1);
    t28 = (t27 + 12U);
    *((unsigned int *)t28) = t10;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t7, (unsigned char)2, t21, t25, t30);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t1);
    t7 = (t0 + 7276);
    t21 = (t0 + 7278);
    t25 = (t0 + 7282);
    t27 = (t30 + 0U);
    t28 = (t27 + 0U);
    *((int *)t28) = 1;
    t28 = (t27 + 4U);
    *((int *)t28) = 10;
    t28 = (t27 + 8U);
    *((int *)t28) = 1;
    t9 = (10 - 1);
    t10 = (t9 * 1);
    t10 = (t10 + 1);
    t28 = (t27 + 12U);
    *((unsigned int *)t28) = t10;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t7, (unsigned char)2, t21, t25, t30);

LAB1:    return;
LAB3:    *((char **)t12) = t2;
    goto LAB2;

LAB5:    *((char **)t16) = t3;
    goto LAB4;

LAB10:    xsi_saveStackAndSuspend(t1);
    goto LAB11;

}

void work_a_0946231850_3212880686_sub_890385419_54575813(char *t0, char *t1, char *t2)
{
    char t4[24];
    char t5[16];
    char t24[16];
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
    int64 t18;
    char *t19;
    char *t20;
    char *t21;
    char *t22;
    char *t23;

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
    work_a_0946231850_3212880686_sub_2452148843_54575813(t0, t1);
    t6 = (t0 + 4416);
    t12 = (t6 + 56U);
    t13 = *((char **)t12);
    t14 = (t13 + 56U);
    t15 = *((char **)t14);
    t16 = (t0 + 7124U);
    t17 = (t16 + 12U);
    t9 = *((unsigned int *)t17);
    t9 = (t9 * 1U);
    memcpy(t15, t2, t9);
    xsi_driver_first_trans_fast(t6);
    t6 = (t0 + 4352);
    t12 = (t6 + 56U);
    t13 = *((char **)t12);
    t14 = (t13 + 56U);
    t15 = *((char **)t14);
    *((unsigned char *)t15) = (unsigned char)3;
    xsi_driver_first_trans_fast(t6);
    t18 = (1 * 1000LL);
    xsi_process_wait(t1, t18);

LAB7:    t6 = (t1 + 88U);
    t12 = *((char **)t6);
    t13 = (t12 + 2480U);
    *((unsigned int *)t13) = 1U;
    t14 = (t1 + 88U);
    t15 = *((char **)t14);
    t16 = (t15 + 0U);
    getcontext(t16);
    t17 = (t1 + 88U);
    t19 = *((char **)t17);
    t20 = (t19 + 2480U);
    t9 = *((unsigned int *)t20);
    if (t9 == 1)
        goto LAB8;

LAB9:    t21 = (t1 + 88U);
    t22 = *((char **)t21);
    t23 = (t22 + 2480U);
    *((unsigned int *)t23) = 3U;

LAB5:
LAB6:
LAB4:    t6 = (t0 + 7292);
    t13 = (t0 + 7294);
    t15 = (t0 + 7298);
    t17 = (t24 + 0U);
    t19 = (t17 + 0U);
    *((int *)t19) = 1;
    t19 = (t17 + 4U);
    *((int *)t19) = 14;
    t19 = (t17 + 8U);
    *((int *)t19) = 1;
    t8 = (14 - 1);
    t9 = (t8 * 1);
    t9 = (t9 + 1);
    t19 = (t17 + 12U);
    *((unsigned int *)t19) = t9;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t6, (unsigned char)2, t13, t15, t24);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t1);
    t6 = (t0 + 7312);
    t13 = (t0 + 7314);
    t15 = (t0 + 7318);
    t17 = (t24 + 0U);
    t19 = (t17 + 0U);
    *((int *)t19) = 1;
    t19 = (t17 + 4U);
    *((int *)t19) = 12;
    t19 = (t17 + 8U);
    *((int *)t19) = 1;
    t8 = (12 - 1);
    t9 = (t8 * 1);
    t9 = (t9 + 1);
    t19 = (t17 + 12U);
    *((unsigned int *)t19) = t9;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t1, (unsigned char)2, t6, (unsigned char)2, t13, t15, t24);

LAB1:    return;
LAB3:    *((char **)t7) = t2;
    goto LAB2;

LAB8:    xsi_saveStackAndSuspend(t1);
    goto LAB9;

}

static void work_a_0946231850_3212880686_p_1(char *t0)
{
    char t10[16];
    char *t1;
    char *t2;
    char *t3;
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    int64 t9;
    char *t11;
    char *t12;
    int t13;
    unsigned int t14;

LAB0:    t1 = (t0 + 3840U);
    t2 = *((char **)t1);
    if (t2 == 0)
        goto LAB2;

LAB3:    goto *t2;

LAB2:    xsi_set_current_line(188, ng0);
    t2 = (t0 + 3648);
    work_a_0946231850_3212880686_sub_2452148843_54575813(t0, t2);
    xsi_set_current_line(190, ng0);
    t2 = (t0 + 7330);
    t4 = (t0 + 4416);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 4U);
    xsi_driver_first_trans_fast(t4);
    xsi_set_current_line(191, ng0);
    t2 = (t0 + 4352);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(193, ng0);
    t9 = (1 * 1000LL);
    t2 = (t0 + 3648);
    xsi_process_wait(t2, t9);

LAB6:    *((char **)t1) = &&LAB7;

LAB1:    return;
LAB4:    xsi_set_current_line(194, ng0);
    t2 = (t0 + 3648);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t2);
    xsi_set_current_line(196, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7334);
    t5 = (t0 + 7336);
    t7 = (t0 + 7340);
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
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t10);
    xsi_set_current_line(204, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7353);
    t5 = (t0 + 7357);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(205, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7359);
    t5 = (t0 + 7363);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(206, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7365);
    t5 = (t0 + 7369);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(207, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7371);
    t5 = (t0 + 7375);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(208, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7377);
    t5 = (t0 + 7381);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(214, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7383);
    t5 = (t0 + 7387);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(215, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7389);
    t5 = (t0 + 7393);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(216, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7395);
    t5 = (t0 + 7399);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(217, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7401);
    t5 = (t0 + 7405);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(218, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7407);
    t5 = (t0 + 7411);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(219, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7413);
    t5 = (t0 + 7417);
    work_a_0946231850_3212880686_sub_948636137_54575813(t0, t2, t3, t5);
    xsi_set_current_line(225, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7419);
    work_a_0946231850_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(226, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7423);
    work_a_0946231850_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(227, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7427);
    work_a_0946231850_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(228, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7431);
    work_a_0946231850_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(229, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7435);
    work_a_0946231850_3212880686_sub_890385419_54575813(t0, t2, t3);
    xsi_set_current_line(235, ng0);
    t2 = (t0 + 3648);
    work_a_0946231850_3212880686_sub_2452148843_54575813(t0, t2);
    xsi_set_current_line(237, ng0);
    t2 = (t0 + 7439);
    t4 = (t0 + 4416);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 4U);
    xsi_driver_first_trans_fast(t4);
    xsi_set_current_line(238, ng0);
    t2 = (t0 + 4352);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)3;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(240, ng0);
    t2 = (t0 + 3648);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t2);
    xsi_set_current_line(241, ng0);
    t2 = (t0 + 3648);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t2);
    xsi_set_current_line(242, ng0);
    t2 = (t0 + 3648);
    work_a_0946231850_3212880686_sub_2033424711_54575813(t0, t2);
    xsi_set_current_line(244, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7443);
    t5 = (t0 + 7445);
    t7 = (t0 + 7449);
    t11 = (t10 + 0U);
    t12 = (t11 + 0U);
    *((int *)t12) = 1;
    t12 = (t11 + 4U);
    *((int *)t12) = 12;
    t12 = (t11 + 8U);
    *((int *)t12) = 1;
    t13 = (12 - 1);
    t14 = (t13 * 1);
    t14 = (t14 + 1);
    t12 = (t11 + 12U);
    *((unsigned int *)t12) = t14;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)3, t5, t7, t10);
    xsi_set_current_line(248, ng0);
    t2 = (t0 + 4288);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(249, ng0);
    t9 = (1 * 1000LL);
    t2 = (t0 + 3648);
    xsi_process_wait(t2, t9);

LAB10:    *((char **)t1) = &&LAB11;
    goto LAB1;

LAB5:    goto LAB4;

LAB7:    goto LAB5;

LAB8:    xsi_set_current_line(251, ng0);
    t2 = (t0 + 3648);
    t3 = (t0 + 7461);
    t5 = (t0 + 7463);
    t7 = (t0 + 7467);
    t11 = (t10 + 0U);
    t12 = (t11 + 0U);
    *((int *)t12) = 1;
    t12 = (t11 + 4U);
    *((int *)t12) = 16;
    t12 = (t11 + 8U);
    *((int *)t12) = 1;
    t13 = (16 - 1);
    t14 = (t13 * 1);
    t14 = (t14 + 1);
    t12 = (t11 + 12U);
    *((unsigned int *)t12) = t14;
    work_a_0946231850_3212880686_sub_1024835328_54575813(t0, t2, (unsigned char)2, t3, (unsigned char)2, t5, t7, t10);
    xsi_set_current_line(259, ng0);
    t2 = (t0 + 7483);
    xsi_report(t2, 48U, (unsigned char)0);
    xsi_set_current_line(262, ng0);
    t2 = (t0 + 4480);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)1;
    xsi_driver_first_trans_fast(t2);
    xsi_set_current_line(264, ng0);

LAB14:    *((char **)t1) = &&LAB15;
    goto LAB1;

LAB9:    goto LAB8;

LAB11:    goto LAB9;

LAB12:    goto LAB2;

LAB13:    goto LAB12;

LAB15:    goto LAB13;

}


extern void work_a_0946231850_3212880686_init()
{
	static char *pe[] = {(void *)work_a_0946231850_3212880686_p_0,(void *)work_a_0946231850_3212880686_p_1};
	static char *se[] = {(void *)work_a_0946231850_3212880686_sub_2033424711_54575813,(void *)work_a_0946231850_3212880686_sub_1024835328_54575813,(void *)work_a_0946231850_3212880686_sub_2452148843_54575813,(void *)work_a_0946231850_3212880686_sub_948636137_54575813,(void *)work_a_0946231850_3212880686_sub_890385419_54575813};
	xsi_register_didat("work_a_0946231850_3212880686", "isim/tb_mealy_control_unit_isim_beh.exe.sim/work/a_0946231850_3212880686.didat");
	xsi_register_executes(pe);
	xsi_register_subprogram_executes(se);
}
