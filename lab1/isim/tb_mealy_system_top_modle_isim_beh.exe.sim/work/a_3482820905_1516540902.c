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
static const char *ng0 = "I:/Raiz/Desktop/Processor_Pre_Lab/lrp/lab1/mealy_control_unit.vhd";
extern char *IEEE_P_2592010699;

unsigned char ieee_p_2592010699_sub_1744673427_503743352(char *, char *, unsigned int , unsigned int );


static void work_a_3482820905_1516540902_p_0(char *t0)
{
    unsigned char t1;
    unsigned char t2;
    unsigned char t3;
    unsigned char t4;
    char *t5;
    char *t6;
    unsigned char t8;
    unsigned int t9;
    char *t10;
    char *t11;
    char *t12;
    char *t13;
    unsigned char t15;
    unsigned int t16;
    char *t17;
    char *t18;
    char *t19;
    char *t20;
    unsigned char t22;
    unsigned int t23;
    char *t24;
    char *t25;
    char *t26;
    char *t27;
    unsigned char t29;
    unsigned int t30;
    char *t31;
    char *t32;
    char *t33;
    char *t34;
    unsigned char t36;
    unsigned int t37;
    char *t38;
    char *t39;
    char *t40;
    char *t41;
    char *t42;
    char *t43;
    char *t44;
    char *t45;
    char *t46;
    char *t47;
    char *t48;
    char *t49;
    char *t50;

LAB0:    xsi_set_current_line(28, ng0);
    t5 = (t0 + 1192U);
    t6 = *((char **)t5);
    t5 = (t0 + 8515);
    t8 = 1;
    if (4U == 4U)
        goto LAB17;

LAB18:    t8 = 0;

LAB19:    if (t8 == 1)
        goto LAB14;

LAB15:    t12 = (t0 + 1192U);
    t13 = *((char **)t12);
    t12 = (t0 + 8519);
    t15 = 1;
    if (4U == 4U)
        goto LAB23;

LAB24:    t15 = 0;

LAB25:    t4 = t15;

LAB16:    if (t4 == 1)
        goto LAB11;

LAB12:    t19 = (t0 + 1192U);
    t20 = *((char **)t19);
    t19 = (t0 + 8523);
    t22 = 1;
    if (4U == 4U)
        goto LAB29;

LAB30:    t22 = 0;

LAB31:    t3 = t22;

LAB13:    if (t3 == 1)
        goto LAB8;

LAB9:    t26 = (t0 + 1192U);
    t27 = *((char **)t26);
    t26 = (t0 + 8527);
    t29 = 1;
    if (4U == 4U)
        goto LAB35;

LAB36:    t29 = 0;

LAB37:    t2 = t29;

LAB10:    if (t2 == 1)
        goto LAB5;

LAB6:    t33 = (t0 + 1192U);
    t34 = *((char **)t33);
    t33 = (t0 + 8531);
    t36 = 1;
    if (4U == 4U)
        goto LAB41;

LAB42:    t36 = 0;

LAB43:    t1 = t36;

LAB7:    if (t1 != 0)
        goto LAB3;

LAB4:
LAB47:    t45 = (t0 + 5144);
    t46 = (t45 + 56U);
    t47 = *((char **)t46);
    t48 = (t47 + 56U);
    t49 = *((char **)t48);
    *((unsigned char *)t49) = (unsigned char)2;
    xsi_driver_first_trans_fast(t45);

LAB2:    t50 = (t0 + 5016);
    *((int *)t50) = 1;

LAB1:    return;
LAB3:    t40 = (t0 + 5144);
    t41 = (t40 + 56U);
    t42 = *((char **)t41);
    t43 = (t42 + 56U);
    t44 = *((char **)t43);
    *((unsigned char *)t44) = (unsigned char)3;
    xsi_driver_first_trans_fast(t40);
    goto LAB2;

LAB5:    t1 = (unsigned char)1;
    goto LAB7;

LAB8:    t2 = (unsigned char)1;
    goto LAB10;

LAB11:    t3 = (unsigned char)1;
    goto LAB13;

LAB14:    t4 = (unsigned char)1;
    goto LAB16;

LAB17:    t9 = 0;

LAB20:    if (t9 < 4U)
        goto LAB21;
    else
        goto LAB19;

LAB21:    t10 = (t6 + t9);
    t11 = (t5 + t9);
    if (*((unsigned char *)t10) != *((unsigned char *)t11))
        goto LAB18;

LAB22:    t9 = (t9 + 1);
    goto LAB20;

LAB23:    t16 = 0;

LAB26:    if (t16 < 4U)
        goto LAB27;
    else
        goto LAB25;

LAB27:    t17 = (t13 + t16);
    t18 = (t12 + t16);
    if (*((unsigned char *)t17) != *((unsigned char *)t18))
        goto LAB24;

LAB28:    t16 = (t16 + 1);
    goto LAB26;

LAB29:    t23 = 0;

LAB32:    if (t23 < 4U)
        goto LAB33;
    else
        goto LAB31;

LAB33:    t24 = (t20 + t23);
    t25 = (t19 + t23);
    if (*((unsigned char *)t24) != *((unsigned char *)t25))
        goto LAB30;

LAB34:    t23 = (t23 + 1);
    goto LAB32;

LAB35:    t30 = 0;

LAB38:    if (t30 < 4U)
        goto LAB39;
    else
        goto LAB37;

LAB39:    t31 = (t27 + t30);
    t32 = (t26 + t30);
    if (*((unsigned char *)t31) != *((unsigned char *)t32))
        goto LAB36;

LAB40:    t30 = (t30 + 1);
    goto LAB38;

LAB41:    t37 = 0;

LAB44:    if (t37 < 4U)
        goto LAB45;
    else
        goto LAB43;

LAB45:    t38 = (t34 + t37);
    t39 = (t33 + t37);
    if (*((unsigned char *)t38) != *((unsigned char *)t39))
        goto LAB42;

LAB46:    t37 = (t37 + 1);
    goto LAB44;

LAB48:    goto LAB2;

}

static void work_a_3482820905_1516540902_p_1(char *t0)
{
    unsigned char t1;
    unsigned char t2;
    unsigned char t3;
    unsigned char t4;
    unsigned char t5;
    char *t6;
    char *t7;
    unsigned char t9;
    unsigned int t10;
    char *t11;
    char *t12;
    char *t13;
    char *t14;
    unsigned char t16;
    unsigned int t17;
    char *t18;
    char *t19;
    char *t20;
    char *t21;
    unsigned char t23;
    unsigned int t24;
    char *t25;
    char *t26;
    char *t27;
    char *t28;
    unsigned char t30;
    unsigned int t31;
    char *t32;
    char *t33;
    char *t34;
    char *t35;
    unsigned char t37;
    unsigned int t38;
    char *t39;
    char *t40;
    char *t41;
    char *t42;
    unsigned char t44;
    unsigned int t45;
    char *t46;
    char *t47;
    char *t48;
    char *t49;
    char *t50;
    char *t51;
    char *t52;
    char *t53;
    char *t54;
    char *t55;
    char *t56;
    char *t57;
    char *t58;

LAB0:    xsi_set_current_line(36, ng0);
    t6 = (t0 + 1192U);
    t7 = *((char **)t6);
    t6 = (t0 + 8535);
    t9 = 1;
    if (4U == 4U)
        goto LAB20;

LAB21:    t9 = 0;

LAB22:    if (t9 == 1)
        goto LAB17;

LAB18:    t13 = (t0 + 1192U);
    t14 = *((char **)t13);
    t13 = (t0 + 8539);
    t16 = 1;
    if (4U == 4U)
        goto LAB26;

LAB27:    t16 = 0;

LAB28:    t5 = t16;

LAB19:    if (t5 == 1)
        goto LAB14;

LAB15:    t20 = (t0 + 1192U);
    t21 = *((char **)t20);
    t20 = (t0 + 8543);
    t23 = 1;
    if (4U == 4U)
        goto LAB32;

LAB33:    t23 = 0;

LAB34:    t4 = t23;

LAB16:    if (t4 == 1)
        goto LAB11;

LAB12:    t27 = (t0 + 1192U);
    t28 = *((char **)t27);
    t27 = (t0 + 8547);
    t30 = 1;
    if (4U == 4U)
        goto LAB38;

LAB39:    t30 = 0;

LAB40:    t3 = t30;

LAB13:    if (t3 == 1)
        goto LAB8;

LAB9:    t34 = (t0 + 1192U);
    t35 = *((char **)t34);
    t34 = (t0 + 8551);
    t37 = 1;
    if (4U == 4U)
        goto LAB44;

LAB45:    t37 = 0;

LAB46:    t2 = t37;

LAB10:    if (t2 == 1)
        goto LAB5;

LAB6:    t41 = (t0 + 1192U);
    t42 = *((char **)t41);
    t41 = (t0 + 8555);
    t44 = 1;
    if (4U == 4U)
        goto LAB50;

LAB51:    t44 = 0;

LAB52:    t1 = t44;

LAB7:    if (t1 != 0)
        goto LAB3;

LAB4:
LAB56:    t53 = (t0 + 5208);
    t54 = (t53 + 56U);
    t55 = *((char **)t54);
    t56 = (t55 + 56U);
    t57 = *((char **)t56);
    *((unsigned char *)t57) = (unsigned char)2;
    xsi_driver_first_trans_fast(t53);

LAB2:    t58 = (t0 + 5032);
    *((int *)t58) = 1;

LAB1:    return;
LAB3:    t48 = (t0 + 5208);
    t49 = (t48 + 56U);
    t50 = *((char **)t49);
    t51 = (t50 + 56U);
    t52 = *((char **)t51);
    *((unsigned char *)t52) = (unsigned char)3;
    xsi_driver_first_trans_fast(t48);
    goto LAB2;

LAB5:    t1 = (unsigned char)1;
    goto LAB7;

LAB8:    t2 = (unsigned char)1;
    goto LAB10;

LAB11:    t3 = (unsigned char)1;
    goto LAB13;

LAB14:    t4 = (unsigned char)1;
    goto LAB16;

LAB17:    t5 = (unsigned char)1;
    goto LAB19;

LAB20:    t10 = 0;

LAB23:    if (t10 < 4U)
        goto LAB24;
    else
        goto LAB22;

LAB24:    t11 = (t7 + t10);
    t12 = (t6 + t10);
    if (*((unsigned char *)t11) != *((unsigned char *)t12))
        goto LAB21;

LAB25:    t10 = (t10 + 1);
    goto LAB23;

LAB26:    t17 = 0;

LAB29:    if (t17 < 4U)
        goto LAB30;
    else
        goto LAB28;

LAB30:    t18 = (t14 + t17);
    t19 = (t13 + t17);
    if (*((unsigned char *)t18) != *((unsigned char *)t19))
        goto LAB27;

LAB31:    t17 = (t17 + 1);
    goto LAB29;

LAB32:    t24 = 0;

LAB35:    if (t24 < 4U)
        goto LAB36;
    else
        goto LAB34;

LAB36:    t25 = (t21 + t24);
    t26 = (t20 + t24);
    if (*((unsigned char *)t25) != *((unsigned char *)t26))
        goto LAB33;

LAB37:    t24 = (t24 + 1);
    goto LAB35;

LAB38:    t31 = 0;

LAB41:    if (t31 < 4U)
        goto LAB42;
    else
        goto LAB40;

LAB42:    t32 = (t28 + t31);
    t33 = (t27 + t31);
    if (*((unsigned char *)t32) != *((unsigned char *)t33))
        goto LAB39;

LAB43:    t31 = (t31 + 1);
    goto LAB41;

LAB44:    t38 = 0;

LAB47:    if (t38 < 4U)
        goto LAB48;
    else
        goto LAB46;

LAB48:    t39 = (t35 + t38);
    t40 = (t34 + t38);
    if (*((unsigned char *)t39) != *((unsigned char *)t40))
        goto LAB45;

LAB49:    t38 = (t38 + 1);
    goto LAB47;

LAB50:    t45 = 0;

LAB53:    if (t45 < 4U)
        goto LAB54;
    else
        goto LAB52;

LAB54:    t46 = (t42 + t45);
    t47 = (t41 + t45);
    if (*((unsigned char *)t46) != *((unsigned char *)t47))
        goto LAB51;

LAB55:    t45 = (t45 + 1);
    goto LAB53;

LAB57:    goto LAB2;

}

static void work_a_3482820905_1516540902_p_2(char *t0)
{
    char *t1;
    char *t2;
    unsigned char t3;
    unsigned char t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    char *t9;

LAB0:    xsi_set_current_line(47, ng0);
    t1 = (t0 + 1032U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t4 = (t3 == (unsigned char)2);
    if (t4 != 0)
        goto LAB2;

LAB4:    t1 = (t0 + 1472U);
    t3 = ieee_p_2592010699_sub_1744673427_503743352(IEEE_P_2592010699, t1, 0U, 0U);
    if (t3 != 0)
        goto LAB5;

LAB6:
LAB3:    t1 = (t0 + 5048);
    *((int *)t1) = 1;

LAB1:    return;
LAB2:    xsi_set_current_line(48, ng0);
    t1 = (t0 + 5272);
    t5 = (t1 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    *((unsigned char *)t8) = (unsigned char)0;
    xsi_driver_first_trans_fast(t1);
    goto LAB3;

LAB5:    xsi_set_current_line(51, ng0);
    t2 = (t0 + 2472U);
    t5 = *((char **)t2);
    t4 = *((unsigned char *)t5);
    t2 = (t0 + 5272);
    t6 = (t2 + 56U);
    t7 = *((char **)t6);
    t8 = (t7 + 56U);
    t9 = *((char **)t8);
    *((unsigned char *)t9) = t4;
    xsi_driver_first_trans_fast(t2);
    goto LAB3;

}

static void work_a_3482820905_1516540902_p_3(char *t0)
{
    char *t1;
    char *t2;
    unsigned char t3;
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    unsigned char t9;
    unsigned char t10;
    unsigned char t11;
    unsigned char t12;
    unsigned char t13;
    unsigned char t14;
    unsigned char t15;
    unsigned char t16;
    char *t17;
    char *t18;
    char *t19;
    static char *nl0[] = {&&LAB6, &&LAB7, &&LAB8, &&LAB9, &&LAB10};

LAB0:    xsi_set_current_line(61, ng0);
    t1 = (t0 + 2312U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t1 = (t0 + 5336);
    t4 = (t1 + 56U);
    t5 = *((char **)t4);
    t6 = (t5 + 56U);
    t7 = *((char **)t6);
    *((unsigned char *)t7) = t3;
    xsi_driver_first_trans_fast(t1);
    xsi_set_current_line(62, ng0);
    t1 = (t0 + 5400);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(63, ng0);
    t1 = (t0 + 8559);
    t4 = (t0 + 5464);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 2U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(64, ng0);
    t1 = (t0 + 5528);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(65, ng0);
    t1 = (t0 + 8561);
    t4 = (t0 + 5592);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 4U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(67, ng0);
    t1 = (t0 + 1032U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t9 = (t3 == (unsigned char)2);
    if (t9 != 0)
        goto LAB2;

LAB4:    xsi_set_current_line(71, ng0);
    t1 = (t0 + 2312U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t1 = (char *)((nl0) + t3);
    goto **((char **)t1);

LAB2:    xsi_set_current_line(68, ng0);
    t1 = (t0 + 5336);
    t4 = (t1 + 56U);
    t5 = *((char **)t4);
    t6 = (t5 + 56U);
    t7 = *((char **)t6);
    *((unsigned char *)t7) = (unsigned char)0;
    xsi_driver_first_trans_fast(t1);

LAB3:    t1 = (t0 + 5064);
    *((int *)t1) = 1;

LAB1:    return;
LAB5:    goto LAB3;

LAB6:    xsi_set_current_line(76, ng0);
    t4 = (t0 + 1352U);
    t5 = *((char **)t4);
    t10 = *((unsigned char *)t5);
    t11 = (t10 == (unsigned char)3);
    if (t11 == 1)
        goto LAB14;

LAB15:    t9 = (unsigned char)0;

LAB16:    if (t9 != 0)
        goto LAB11;

LAB13:    xsi_set_current_line(85, ng0);
    t1 = (t0 + 5336);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)0;
    xsi_driver_first_trans_fast(t1);

LAB12:    goto LAB5;

LAB7:    xsi_set_current_line(91, ng0);
    t1 = (t0 + 5336);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast(t1);
    xsi_set_current_line(92, ng0);
    t1 = (t0 + 5400);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)3;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(93, ng0);
    t1 = (t0 + 8567);
    t4 = (t0 + 5464);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 2U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(94, ng0);
    t1 = (t0 + 5528);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    goto LAB5;

LAB8:    xsi_set_current_line(99, ng0);
    t1 = (t0 + 2632U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t9 = (t3 == (unsigned char)3);
    if (t9 != 0)
        goto LAB20;

LAB22:    t1 = (t0 + 2792U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t9 = (t3 == (unsigned char)3);
    if (t9 != 0)
        goto LAB23;

LAB24:    xsi_set_current_line(116, ng0);
    t1 = (t0 + 5336);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)0;
    xsi_driver_first_trans_fast(t1);

LAB21:    goto LAB5;

LAB9:    xsi_set_current_line(122, ng0);
    t1 = (t0 + 5336);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)4;
    xsi_driver_first_trans_fast(t1);
    xsi_set_current_line(123, ng0);
    t1 = (t0 + 5400);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(124, ng0);
    t1 = (t0 + 8573);
    t4 = (t0 + 5464);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 2U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(125, ng0);
    t1 = (t0 + 5528);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)3;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(126, ng0);
    t1 = (t0 + 1192U);
    t2 = *((char **)t1);
    t1 = (t0 + 5592);
    t4 = (t1 + 56U);
    t5 = *((char **)t4);
    t6 = (t5 + 56U);
    t7 = *((char **)t6);
    memcpy(t7, t2, 4U);
    xsi_driver_first_trans_fast_port(t1);
    goto LAB5;

LAB10:    xsi_set_current_line(131, ng0);
    t1 = (t0 + 5336);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)4;
    xsi_driver_first_trans_fast(t1);
    xsi_set_current_line(132, ng0);
    t1 = (t0 + 5400);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(133, ng0);
    t1 = (t0 + 8575);
    t4 = (t0 + 5464);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 2U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(134, ng0);
    t1 = (t0 + 5528);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    goto LAB5;

LAB11:    xsi_set_current_line(79, ng0);
    t4 = (t0 + 5336);
    t8 = (t4 + 56U);
    t17 = *((char **)t8);
    t18 = (t17 + 56U);
    t19 = *((char **)t18);
    *((unsigned char *)t19) = (unsigned char)1;
    xsi_driver_first_trans_fast(t4);
    xsi_set_current_line(80, ng0);
    t1 = (t0 + 5400);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(81, ng0);
    t1 = (t0 + 8565);
    t4 = (t0 + 5464);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 2U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(82, ng0);
    t1 = (t0 + 5528);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    goto LAB12;

LAB14:    t4 = (t0 + 2632U);
    t6 = *((char **)t4);
    t13 = *((unsigned char *)t6);
    t14 = (t13 == (unsigned char)3);
    if (t14 == 1)
        goto LAB17;

LAB18:    t4 = (t0 + 2792U);
    t7 = *((char **)t4);
    t15 = *((unsigned char *)t7);
    t16 = (t15 == (unsigned char)3);
    t12 = t16;

LAB19:    t9 = t12;
    goto LAB16;

LAB17:    t12 = (unsigned char)1;
    goto LAB19;

LAB20:    xsi_set_current_line(101, ng0);
    t1 = (t0 + 5336);
    t4 = (t1 + 56U);
    t5 = *((char **)t4);
    t6 = (t5 + 56U);
    t7 = *((char **)t6);
    *((unsigned char *)t7) = (unsigned char)3;
    xsi_driver_first_trans_fast(t1);
    xsi_set_current_line(102, ng0);
    t1 = (t0 + 5400);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(103, ng0);
    t1 = (t0 + 8569);
    t4 = (t0 + 5464);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 2U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(104, ng0);
    t1 = (t0 + 5528);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(105, ng0);
    t1 = (t0 + 1192U);
    t2 = *((char **)t1);
    t1 = (t0 + 5592);
    t4 = (t1 + 56U);
    t5 = *((char **)t4);
    t6 = (t5 + 56U);
    t7 = *((char **)t6);
    memcpy(t7, t2, 4U);
    xsi_driver_first_trans_fast_port(t1);
    goto LAB21;

LAB23:    xsi_set_current_line(109, ng0);
    t1 = (t0 + 5336);
    t4 = (t1 + 56U);
    t5 = *((char **)t4);
    t6 = (t5 + 56U);
    t7 = *((char **)t6);
    *((unsigned char *)t7) = (unsigned char)3;
    xsi_driver_first_trans_fast(t1);
    xsi_set_current_line(110, ng0);
    t1 = (t0 + 5400);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(111, ng0);
    t1 = (t0 + 8571);
    t4 = (t0 + 5464);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t1, 2U);
    xsi_driver_first_trans_fast_port(t4);
    xsi_set_current_line(112, ng0);
    t1 = (t0 + 5528);
    t2 = (t1 + 56U);
    t4 = *((char **)t2);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_fast_port(t1);
    xsi_set_current_line(113, ng0);
    t1 = (t0 + 1192U);
    t2 = *((char **)t1);
    t1 = (t0 + 5592);
    t4 = (t1 + 56U);
    t5 = *((char **)t4);
    t6 = (t5 + 56U);
    t7 = *((char **)t6);
    memcpy(t7, t2, 4U);
    xsi_driver_first_trans_fast_port(t1);
    goto LAB21;

}


extern void work_a_3482820905_1516540902_init()
{
	static char *pe[] = {(void *)work_a_3482820905_1516540902_p_0,(void *)work_a_3482820905_1516540902_p_1,(void *)work_a_3482820905_1516540902_p_2,(void *)work_a_3482820905_1516540902_p_3};
	xsi_register_didat("work_a_3482820905_1516540902", "isim/tb_mealy_system_top_modle_isim_beh.exe.sim/work/a_3482820905_1516540902.didat");
	xsi_register_executes(pe);
}
