Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0924606A33C
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 19:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zrQFogZw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jEPEvzGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zw64nNXeHx0Rej9FCbQcTpRmvzYZXcIlosA110QP1h8=; b=zrQFogZwtaeLkBesDhI4NR4fZ4
	ROSlYKAbr0NyYRgO9+Cr7eYrdwnLUg/PLqMORYgSsAJcIbj5DPo5pizSscM7YNHtS7KA/uJC3s5NV
	YgMWzw0gAlfXNIkIpSMLYitwfupUYQZtbeWwX91JFtGry4IElrBwpfXIZM0k52Mv5ZXmHk/9emR61
	ezNj2k1JdJ1bkxmRBXlqifqbkxmXkaQMsvaVZmHY7XUUdnvM/tqWu282jzFKoen4TbOAspLKgu8pP
	Tx+5+RWyDd3UaopsAoU1ApFYkQ0jtOZpgCSUVlw+rF89QR9ndbn6P7dMmgyX+EoiROW43628SNOR+
	Wy1Y2l5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedH8-00000003TVQ-1Oky;
	Fri, 18 Dec 2026 19:05:54 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGf-00000003T97-0kWM
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:30 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so17565295e9.1
        for <linux-amlogic@lists.infradead.org>; Fri, 18 Dec 2026 11:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620723; x=1798225523; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEjovN+9ZGC8+ikp79DObGNNO0FivASB+gbGa5We8BI=;
        b=jEPEvzGc3O08EUSyyTivLgHKnxD3umKOAsC8vkTPr/aVRb2QcX404H7lBh8tF0P6MD
         8p6bo6WNXhJfxWr2BFNnsaqj2iYml6L6IwZIHgnDF3G5TrsPMkCZwCo4S6wmGh6REPB6
         wUJ7Sbi21/5DaQtAA/C9PJdnnADQLJoyiFMRqAQYE2ao7sBspcCCAxo6/oLPuyZPoZyA
         x1hUHl6SEo7/occ/xVqvp5kgcCtK8VX1kmqJCmPJx40aiQdNSzOgxkou8yJmJvrB/wWH
         Yv9YSI0nM/zAhmDqAvX9iRogLz9vAjvx02WS1hLnUqrmmdtWFg0QHJE4wgkiM14sX3xk
         PRwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620723; x=1798225523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEjovN+9ZGC8+ikp79DObGNNO0FivASB+gbGa5We8BI=;
        b=UaRWfQF8Np/AYUuuo69MEKmXTvnQ/OfX2xxv0Klxx9EM+XkqIfULS7vvZEOD0LE6Wj
         4plGvUGc4rFAZ8Se4chRPpB1XcriUIm043QruiAIXXOIMqjfvPlj01mcdJyrAggEggcp
         IBnWh1VfoT/pbS8sHoZENv2qijbCQfbk8EqvXELwMYWdSUbOZ+xdDa91Cfz2wIS5iMxH
         8D/PnsV852njc/Pp9IT3VbpylcO0Km56cYieMMnvYfF1HNebyLc9Qe01EcmXGJu6zvsy
         b1YTINwc4cFnEA8U7ubFIWpqiayZik/B2s18X8q4+3vmCTeOF7894NVNEc1cXVwau+7w
         YBIQ==
X-Forwarded-Encrypted: i=1; AL+hErGoGQQ1+t+nCV/ypquQ5W6lm1CZFyKUR8yeYdDWZREyM6+baGiCfMoE9c066joZqCGsnm//wvfm6rxc/S7W@lists.infradead.org
X-Gm-Message-State: AB4q+uFvAg3qlazkRhf5OxTacmRTg4Q1t63canMpYkz8bhrypqxRBDYT
	IRC7swt6TsZm33RyIqhgjpRFoAeJTuIomkTk+QYrwcXC2nR+iUTAcwjdY3CPPtQNPRM=
X-Gm-Gg: AZFdTZcyHZZ8Cb9BunrIBJ2bK/g4vZf6XA6nJqoZGe/OlJYwtU2GsnMjStOdXDq12tF
	a5XBItcJPpX32kZkSHc3DbA6Eo79Hs9aD3QyBgsFhv7cQn6fMU4CgML9JKtasjCfULj4YnqmJ+R
	Zos6dcDlLQtQlArd4ZXFmT+uGKnCPySruCdnO+gueRvT6XMkewjnXpS5paBzkv4DaF1lX6pvIwo
	4DVyIdOJuEx/v/AtS50vP1Jgq2CqomZ1sO/12US0kkNXyx6XrLc0CuKknBNO7H1dlDNugYRRDlG
	RSforcpo2ii6r4ZqRpd2OBwDT0OayZWfvSc5ns+JAUFABJkKup5nprRLneYGOw2GjgNKHL5eRl5
	9GbDx19ree58D0KqI2rVFh2SAM3C14dKGVMJfjoypv2YMLRdtepRdLwrQd+F5wwa6m7WX3SgKAW
	acHYEwPJFwIfVywSGHMPLOfZRfz56BAiyQJi1Usw1BpDSRiqWMQLO9edetfJsRN/GGjwc0KVVBa
	OSC3y/kzQ179ffnC0BRkcUfE4w4IIGf2LLdP8c1PjTuBLyekwvmHbISIpuxnuPUzuOaprH/s6lE
	sYe2Ysk4wwoxEe3ep0eV23QDHDwkSlUAEjmosIvEz6o/LvY7roppZhJ9Z11UVnMZt8+LBA==
X-Received: by 2002:a05:600c:314a:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bd9e0bba58mr127166885e9.13.1797620723651;
        Fri, 18 Dec 2026 11:05:23 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b7314sm14025365e9.7.2026.12.18.11.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:23 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:09 +0100
Subject: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3508; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PcfF2F4Hf233PHPcyxcO6F1Y+pjM/kGProHFOqc00SA=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/e9LVY69v+bv3wMs5hk6HEy+XnV29tjFZOZJxeP
 tslb9W6jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEyEfRPDP/2zl72FDs20tpV6
 ttPcffbXQ9lBuU2Ljm8WfSF/Mi3iVDwjw6cpSZv7U1hOzvIQ55xy8unjheWbt7q5MTLsFwtQM09
 8xwEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_110527_723353_646CAD70 
X-CRM114-Status: GOOD (  15.56  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk_change_rate() has its own copy of the parent switch sequence of
__clk_set_parent(). This copy has no error handling. If the hardware
refuses the switch, the framework continues as if the clock has the new
parent.

Use __clk_set_parent() in clk_change_rate(). When the clock has
set_rate_and_parent(), __clk_set_parent() can now program the rate
together with the parent.

If the hardware refuses the switch, the clock tree now keeps the old
parent, as the hardware does. clk_change_rate() still does not report
the error.

Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index c8ab47762194..16ca51eae750 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2228,8 +2228,16 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 }
 
+/*
+ * Switch a clock to a new parent. If the hardware refuses, put the tree
+ * back on the old parent.
+ *
+ * If rate_change is true, the switch is part of a rate change and
+ * core->new_rate is valid. The clock then gets its new rate together with
+ * its new parent if it has set_rate_and_parent().
+ */
 static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
-			    u8 p_index)
+			    u8 p_index, bool rate_change)
 {
 	unsigned long flags;
 	int ret = 0;
@@ -2240,7 +2248,10 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent(core, parent);
 
 	/* change clock input source */
-	if (parent && core->ops->set_parent)
+	if (parent && rate_change && core->ops->set_rate_and_parent)
+		ret = core->ops->set_rate_and_parent(core->hw, core->new_rate,
+						     parent->rate, p_index);
+	else if (parent && core->ops->set_parent)
 		ret = core->ops->set_parent(core->hw, p_index);
 
 	trace_clk_set_parent_complete(core, parent);
@@ -2477,7 +2488,6 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
-	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
@@ -2499,20 +2509,10 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
-		trace_clk_set_parent(core, core->new_parent);
-
-		if (core->ops->set_rate_and_parent) {
+		__clk_set_parent(core, core->new_parent, core->new_parent_index,
+				 true);
+		if (core->ops->set_rate_and_parent)
 			skip_set_rate = true;
-			core->ops->set_rate_and_parent(core->hw, core->new_rate,
-					best_parent_rate,
-					core->new_parent_index);
-		} else if (core->ops->set_parent) {
-			core->ops->set_parent(core->hw, core->new_parent_index);
-		}
-
-		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
@@ -3031,7 +3031,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		goto runtime_put;
 
 	/* do the re-parent */
-	ret = __clk_set_parent(core, parent, p_index);
+	ret = __clk_set_parent(core, parent, p_index, false);
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
