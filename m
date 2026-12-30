Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F936606A684
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aVyXux/z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nhYpiCNk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=62YTCyxbwcRljUvKTYEKvExkERgF3VKafofMtBh/qAs=; b=aVyXux/zBHDAqX946rlXzw4/NF
	cZ/iEd8ob5tjCZPA8DMtuvoJerLWsqeYGkwR+Gq/DLlLN+dtZUHRqIc2m98OyNEiCFuWqjI5F02le
	R2gl4UiSXDqn0dx6MqdpMw40kgz/1IV1dE9IQxtFzNX8KYM2k0IOH+8vH/tyJdiJiKO6w6gJa91C4
	060GrPc6DeeZSVgcktcHQ0jh19EZD4atQwW+IGcNIZBixf9lofkZY29ndCp62ImuiSwA0TnhjpU77
	2wThmjI1azWKgKXOqBF80AzaIHWe750BFbGAQrYwPxFFrn61jRoT8Imiq3mDtSCyZHb4lP7slEkX8
	C/MkTZ/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2DG-00000006W8k-3To3;
	Wed, 30 Dec 2026 22:32:06 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CK-00000006V04-2kur
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:10 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso3510269f8f.1
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669867; x=1799274667; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=nhYpiCNkQMrAnLHd5Fj2i4l+bUJhMjxhCni2yVdGAersW+iLM98W5263yIlrCZubYj
         IKlTBQs11oZTmgo+lC4xmxhhAr1wXCOuFezx2YNGZK9oT0Nzoipfe2pTACRBVnZ/bYHy
         zISACBnSaGbctY7Om//orTnYP00iJfcKuEomZEuhi6V2E6HCp4UklCSBYzHdYAEE+aEs
         UQz30RrGUeCU5O7EAH0M0z2kXbSOZv9tLx858pbDw+90+fTnP6wvJuVRp2HrDstni/YS
         /D3MbpDrBf73bno8FNpJTTBqe6OJYxQvlkCpOXShJgL8+lmz/HJAZisr3AtBwabZSyMX
         eArA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669867; x=1799274667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=ca788toe6QUZAZipGvp9i+lwB/nzW/OJnbByTD3aB4n8Ykvc+N7ejqHb8UTTbU7zq3
         4r/wR62umt5jjOdSh8vwv+8/rykYNfdvxjz5iRFADJ/DEqtS+mq5coh8mGjTh+gwTph7
         yITzvvukGblwb1PYzmHmqaSkijSl1f5eqVfVBCJwyhnQS0wymphWMXshCKR+Ft5biN5K
         uZh6pGCGoyvRwhQIP/c+c8FHmyUeUcpxUiB2aGtYp0r6D6/SNWMI8o715KVvGHocDipG
         p6eIkAdnupztfGZ08wzGgJoYR7ZNQvptW7fOnmq8v/LEjG6y2WWChq3PWw4WEDtD33j9
         Hgzw==
X-Forwarded-Encrypted: i=1; AL+hErH6IHXEHOPgBY2iUmMqh3OLctmognc7LuONY+MOX6GdCD7QQuwoU3SX6XgX6eQrcEOUA5vUfmq1IfICu7Br@lists.infradead.org
X-Gm-Message-State: AB4q+uGNKtpqtCSvrKYrcmtEkLF+OUEZ5FGrkCWindB6JduJgb/kR+e4
	n5IiU6bjsXjgsCWF2Hze9e78NLIeC0GPtWJrXazFHloeaOjfh2xweE68Sx/YGfIqzxw=
X-Gm-Gg: AZFdTZd8/nUpADvPiVnXVC+aeTsMSskQ+r0Utqwzi4mAC0FCt5sp7P+bXGaqL+O+kp0
	Q08KTMizbUztm3ny6kGdijyPv5Qn1N0PqZ94Lz2K8zPIaAcWsGAC5R40VO+E1ekMrQw8+q/Z7oZ
	n0HWH+VjUOZlrwurEyEuoNjnk2ibEjTssTo7gjAuWhrX8mJDYbPCVjFK54jir2phQy1uxc9rXKo
	vmDT2MplzPaYGLbcGWQjGzURtt8SM2IyvjVMDfHZYDC75hAduHk/AavHai6QVKY8iW2KNTQ6az6
	qN3j4bf5zACZgbPvxfzxlBfaO4pYZpJ5SV58IJHNGh8pNs5KSoa7mOYRB/j2dkcSxzMCipk9DIp
	HoYfIRXwbwuNrXNAOPwiJQ1E8KdjEAqa8BpfBhdO9BMjzJsu0keJRs+X/4Pshcz3tuRZYy2z35M
	cddJ8LrY+HXccG/cYdYLk+sgMB6x2WL1W6Gx87M7a9uRWCfbq6wj275h/jjjX4aNpGpbiXNspy/
	E16TYgLU/Yjqn4gMa0ssBc4eWU1i6G51T/2FR5QdN7i6A72XRRarI95sv+zSnMGeOUENOccI0Fu
	KuJ5FCwAgKGSDgBDs4/2qsdFmJuC3ujVyFB8ji5O9QCCVzWDwbN+7qmdJlPTPRu+Mfq6XQ==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr41995439f8f.4.1798669867143;
        Wed, 30 Dec 2026 14:31:07 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm20249956f8f.22.2026.12.30.14.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:06 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:43 +0100
Subject: [PATCH v2 08/15] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-8-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3650; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=V9IUkH7bJBReHThLFG8aWrzrzlh4mQ32kpY4ZzDErBE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZIxh++ETjy568gMG8lT716kecjkbdpYpSNp/lcre
 2WxfXZIRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACayeAXD/7BLh3/f4Zddd4BJ
 eP733DpBBn05bYMk7xd9N6YFvijYkszI8NC/YF7QwlBz0ZRpE+pi3y7W7ngUnLOtUesbvxBDp2I
 DMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143108_739349_9219E30F 
X-CRM114-Status: GOOD (  16.92  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Cc: <stable+noautosel@kernel.org> # incomplete without the error report that follows
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 5f1c2a8ca3dd..4a854d00e8c4 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2235,8 +2235,16 @@ static void __clk_set_parent_after(struct clk_core *core,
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
@@ -2247,7 +2255,10 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent(core, parent);
 
 	/* change clock input source */
-	if (parent && core->ops->set_parent)
+	if (parent && rate_change && core->ops->set_rate_and_parent)
+		ret = core->ops->set_rate_and_parent(core->hw, core->new_rate,
+						     parent->rate, p_index);
+	else if (parent && core->ops->set_parent)
 		ret = core->ops->set_parent(core->hw, p_index);
 
 	trace_clk_set_parent_complete(core, parent);
@@ -2484,7 +2495,6 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
-	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
@@ -2506,20 +2516,10 @@ static void clk_change_rate(struct clk_core *core)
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
@@ -3053,7 +3053,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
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
