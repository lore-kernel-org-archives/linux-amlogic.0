Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDD1606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 11:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3RC0EY7l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7IOKqCQ2JVAgpgBZJ1qRjNPOCL24aOJEItBECObJOxI=; b=3RC0EY7lw96vECjZpsiBfywvPy
	4Rxa4ErlWdfFIC4Yb7hwwAu14qIffjya+QR70ATwprkjb06tjmJ8m1Ufqvi7A4b18I6XgHcyj+Tv4
	EAe/bqCCrNqzpmoNK4GG1p9Hjx+06KqqlEu85YN9TkrdXWRoDPnS0L/fp/pRKP1qabqPVg31r6tiu
	yGWDq2Re0kNUebeo9qSYsJ+vCNfaTqrwXOhyHqJsURBwLlHo+9iW7wgnnPhAnDjWCffmAarbcJfPB
	psU/Lyko4Vja2o4vDtGP8qtb26vZXZ2GQFVWcEMYaeEcc7Z3jN4EIQhlOXddAoh+9PXlGxTrkmlS+
	t6kBX59Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYitv-0000000BMnx-05yr;
	Wed, 02 Dec 2026 11:53:31 +0000
Received: from mail-wr1-f44.google.com ([209.85.221.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYits-0000000BMmo-0oj9
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 11:53:29 +0000
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1538482f8f.1
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 03:53:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212406; x=1796817206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycuo5BXpjlTCQ0qugnuImpKgI3DBTZpashkPZp+2jv8=;
        b=ifSvpNjchgcfShx9BLNZODsmPwekD+PaYWM7O0iv5RmmJxPZyuM9aJYB1FJT4fWejj
         dtVhk0OFC5TjkvjlICaoGBHmrVcOfxgBc1ubXsnDQV4tOT6EQeWTsciadZ6vRzGJ/PTm
         IV3tHmh7OrwiNYDpXu+TwcNnY9hGe67177rJz2SEI3SGEeFs3OkqVikJBXN30JABPseE
         gv0dsCtHZ9Qj7iMVnelEusBNpDAMsWjSEQJ6kseGLCYhwQxdEtFq6GTWVQGhGb2aOUWO
         H+02iV7zJz8y0vg4i+EvCisEy4biuJI6RQH3cGukRZbHcc6tDxtD1WKBZpdNoZ651qJz
         YK6Q==
X-Forwarded-Encrypted: i=1; AL+hErGKOUV6O5KCGvDuatEgtns2u7784Fd9anvlleKYaEHLFEYEt8KylTUpHz87uAjI5QSuEUo7rU5x764CYQX5@lists.infradead.org
X-Gm-Message-State: APuU4Z9n7KfY+h9NI3coQ+xOwKXnDUz3l9xhMdQaK9mpFulXKpAvVsb7
	fY6Oh94opgL6KEM0TY3dn3A+/HjIb/FYwHZgSrT4x4aXVh7GFbzRKE29
X-Gm-Gg: AZFdTZc/hAOJ28RkSMY+xprL/uLhPa8WlqHyIgWlhdes+EOMN++A8W1Sy/zOFV99l9B
	UN+ugO3queG29JU9vB1sbGo3MTpLsx+sB9giljR5uC+WGXl4bgR+wlFY6wt6SKlplRkha9970M9
	vpf3Mz/2Vsf/hM3GR6PpHFCa4G/aYWkX9mxZEN+y1u7E13H8jxDW1BUslYpMja+IIzfSe1CWrNM
	2XFFSrC8J+AskRCIjEEaCo2aL5FihkSZgytshJKoEpFZiGP0IxIMJCk9aDIyLGX8/7Sp7wBCzkG
	uviwu63pK88pQHczrlqOWbB8ruCVJSekT4qMZy9beIF7YYUSFql+HKgotcX0v8T+9DCrJisrssN
	uuTZNZFVOz0tD97/QeZBt5PpquoKFbEGSQcGUQj+GhhnpC5r3WpvEO+wsMNk32aDIUMTI704Qv/
	XxxSDv/pZAqqDnTCZJr0WWLO9WqE5Dj56Y1MGUCnrAHoLMufYBaVDjGGvkIjWQfppRFHaNJA1/T
	E8jvb2SQJxXAKC80isBTcddAfe1qpTmCGZg/2m1EYymb7Z+ZZwcjhDtXdKgxqN3Jj/p0+2gIylo
	bifPnSYZ2ZKFcOEpC+M07buBcxcXvEfFNm4U+ttChiZfvyE/UYOj+TilUR3rZSACwNH7wBxrmaA
	3DScmgmzqQZPT/Xu8JBhI7c/f
X-Received: by 2002:a05:6000:4908:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4be43dbd129mr32046920f8f.36.1796212405877;
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm81810046f8f.39.2026.12.02.03.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
Date: Wed,  2 Dec 2026 11:53:24 +0000
Message-ID: <20261202115324.269132-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035328_246912_95498DB5 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On T7 boards the always-on PWM outputs set the supply voltages: on the
Khadas VIM4 they drive both CPU clusters, the SoC core, the memory, the
GPU and the NPU.

When the PWM driver is a module, these clocks are still unclaimed when
the kernel switches off unused clocks at boot. Each PWM output then
freezes high or low and its supply jumps to its lowest or highest
voltage. About one cold boot in three hangs or corrupts memory.

Keep these clocks running at boot, as the S4 driver already does for
its PWM clocks.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Suggested-by: Chuan Liu <chuan.liu@amlogic.com>
Link: https://lore.kernel.org/all/b16d8f3a-0f12-4e0e-950a-854d28481519@amlogic.com/
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..2876d9a5499c 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -899,35 +899,35 @@ static T7_COMP_GATE(pwm_f, PWM_CLK_EF_CTRL, 24, 0);
 
 static T7_COMP_SEL(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 
@@ -1015,10 +1015,10 @@ static T7_SYS_PCLK(sys_ts_gpu,		SYS_CLK_EN0_REG2, 31,	0);
 static T7_SYS_PCLK(sys_ts_nna,		SYS_CLK_EN0_REG3, 0,	0);
 static T7_SYS_PCLK(sys_ts_vpu,		SYS_CLK_EN0_REG3, 1,	0);
 static T7_SYS_PCLK(sys_ts_hevc,		SYS_CLK_EN0_REG3, 2,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	0);
-static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	0);
-static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	0);
+static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	CLK_IGNORE_UNUSED);
 static T7_SYS_PCLK(sys_pwm_ab,		SYS_CLK_EN0_REG3, 7,	0);
 static T7_SYS_PCLK(sys_pwm_cd,		SYS_CLK_EN0_REG3, 8,	0);
 static T7_SYS_PCLK(sys_pwm_ef,		SYS_CLK_EN0_REG3, 9,	0);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
